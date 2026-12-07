<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%!
    private static String esc(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (char c : s.toCharArray()) {
            switch (c) {
                case '<':  sb.append("&lt;");   break;
                case '>':  sb.append("&gt;");   break;
                case '&':  sb.append("&amp;");  break;
                case '"':  sb.append("&quot;"); break;
                case '\'': sb.append("&#39;");  break;
                default:   sb.append(c);
            }
        }
        return sb.toString();
    }
%>
<%
    request.setCharacterEncoding("UTF-8");

    // {title, category, level, salary (illustrative USD/yr), skills, description}
    String[][] jobs = {
        {"DevOps Engineer", "DevOps", "Mid",
            "$85k - $135k", "CI/CD, Docker, Kubernetes, Terraform, Linux",
            "Build and maintain pipelines that take code from commit to production reliably."},
        {"Site Reliability Engineer (SRE)", "DevOps", "Senior",
            "$120k - $180k", "SLOs, Prometheus, Grafana, Python/Go, Incident response",
            "Keep services reliable and scalable using engineering practices and error budgets."},
        {"Platform Engineer", "DevOps", "Senior",
            "$125k - $185k", "Kubernetes, Backstage, Helm, ArgoCD, Developer experience",
            "Build internal developer platforms so product teams can ship without friction."},
        {"Release / Build Engineer", "DevOps", "Mid",
            "$80k - $125k", "Jenkins, GitHub Actions, Git, Maven/Gradle, Scripting",
            "Own build systems, versioning and release automation across environments."},
        {"Cloud Engineer", "Cloud", "Mid",
            "$90k - $140k", "AWS/Azure/GCP, Networking, IAM, Terraform, Monitoring",
            "Deploy, operate and optimise cloud infrastructure and services."},
        {"Cloud Architect", "Cloud", "Lead",
            "$140k - $210k", "Well-Architected, Multi-cloud, Migration, Cost, Security",
            "Design secure, resilient and cost-efficient cloud solutions for the business."},
        {"Solutions Architect", "Cloud", "Senior",
            "$120k - $190k", "Cloud design, Customer workshops, Pre-sales, Diagrams",
            "Translate customer needs into cloud architectures and guide adoption."},
        {"Cloud Support Engineer", "Cloud", "Entry",
            "$55k - $85k", "Linux, Networking basics, AWS/Azure, Troubleshooting",
            "Diagnose customer cloud issues and guide them to resolution."},
        {"Kubernetes / Container Engineer", "Containers", "Mid",
            "$100k - $150k", "Kubernetes, Docker, Helm, Service mesh, Autoscaling",
            "Run and secure container clusters and the workloads that live on them."},
        {"Infrastructure as Code Engineer", "Automation", "Mid",
            "$95k - $145k", "Terraform, Ansible, Pulumi, CloudFormation, Git",
            "Turn infrastructure into versioned, reviewable and repeatable code."},
        {"Observability Engineer", "Automation", "Senior",
            "$115k - $170k", "OpenTelemetry, Prometheus, Grafana, ELK, Tracing",
            "Give teams the metrics, logs and traces they need to understand systems."},
        {"DevSecOps Engineer", "Security", "Senior",
            "$115k - $175k", "SAST/DAST, Secrets mgmt, Policy-as-code, Compliance",
            "Embed security checks into pipelines and cloud environments."},
        {"Cloud Security Engineer", "Security", "Senior",
            "$120k - $185k", "IAM, KMS, CSPM, Zero trust, Threat detection",
            "Protect cloud workloads, identities and data against threats."},
        {"MLOps Engineer", "AI & Data", "Senior",
            "$125k - $190k", "Kubeflow, MLflow, Python, GPU infra, Pipelines",
            "Deploy, monitor and scale machine-learning models in production."},
        {"FinOps Analyst", "AI & Data", "Mid",
            "$85k - $130k", "Cost allocation, Billing data, Rightsizing, Reporting",
            "Track and reduce cloud spend while keeping teams productive."},
        {"Cloud Database Administrator", "AI & Data", "Mid",
            "$90k - $140k", "RDS/Aurora, PostgreSQL, Backups, Replication, Tuning",
            "Manage performance, availability and recovery of cloud databases."}
    };

    String[] categories = {"All", "DevOps", "Cloud", "Containers", "Automation", "Security", "AI & Data"};
    String[] levels     = {"All", "Entry", "Mid", "Senior", "Lead"};

    String cat   = request.getParameter("cat");   if (cat == null || cat.isEmpty()) cat = "All";
    String level = request.getParameter("level"); if (level == null || level.isEmpty()) level = "All";
    String q     = request.getParameter("q");     if (q == null) q = "";
    q = q.trim();
    String qLower = q.toLowerCase();

    List<String[]> shown = new ArrayList<String[]>();
    for (String[] j : jobs) {
        boolean okCat = cat.equals("All") || j[1].equals(cat);
        boolean okLvl = level.equals("All") || j[2].equals(level);
        boolean okQ = qLower.isEmpty()
                || j[0].toLowerCase().contains(qLower)
                || j[4].toLowerCase().contains(qLower)
                || j[5].toLowerCase().contains(qLower);
        if (okCat && okLvl && okQ) shown.add(j);
    }

    // {name, url}
    String[][] boards = {
        {"We Work Remotely", "https://weworkremotely.com"},
        {"Remote OK",        "https://remoteok.com"},
        {"Remotive",         "https://remotive.com"},
        {"Himalayas",        "https://himalayas.app"},
        {"Wellfound",        "https://wellfound.com"},
        {"LinkedIn Jobs",    "https://www.linkedin.com/jobs"}
    };
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Remote Cloud &amp; DevOps Jobs</title>
<style>
:root{--bg:#0a0f1e;--card:#121a33;--line:rgba(120,150,255,.16);--text:#e8ecf8;--muted:#8f9bb9;--a:#4f8cff;--b:#22d3ee;--c:#a78bfa;--ok:#34d399}
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:system-ui,-apple-system,Segoe UI,Roboto,sans-serif;background:var(--bg);color:var(--text);line-height:1.6}
a{color:inherit;text-decoration:none}
.wrap{width:min(1150px,92%);margin-inline:auto}

header.hero{padding:90px 0 60px;text-align:center;position:relative;overflow:hidden;background:
  radial-gradient(700px 320px at 15% 0%,rgba(79,140,255,.28),transparent),
  radial-gradient(700px 320px at 90% 10%,rgba(167,139,250,.22),transparent)}
.badge{display:inline-block;padding:6px 16px;border:1px solid var(--line);border-radius:999px;font-size:.82rem;color:#bcd0ff;background:rgba(79,140,255,.08);margin-bottom:22px}
h1{font-size:clamp(2.1rem,5vw,3.6rem);line-height:1.1;letter-spacing:-.02em;margin-bottom:16px}
.grad{background:linear-gradient(100deg,var(--a),var(--b),var(--c));-webkit-background-clip:text;background-clip:text;color:transparent}
.sub{color:var(--muted);max-width:620px;margin:0 auto 30px;font-size:1.08rem}
.stats{display:flex;gap:36px;justify-content:center;flex-wrap:wrap}
.stats b{display:block;font-size:1.8rem}
.stats span{color:var(--muted);font-size:.85rem}

.filters{background:var(--card);border:1px solid var(--line);border-radius:16px;padding:20px;margin:-10px 0 28px;display:grid;grid-template-columns:2fr 1fr 1fr auto;gap:14px;align-items:end}
label{display:block;font-size:.78rem;font-weight:600;color:#c6d0ea;margin-bottom:6px}
input,select{width:100%;padding:12px 14px;border-radius:10px;border:1px solid var(--line);background:#0a0f1e;color:var(--text);font:inherit}
input:focus,select:focus{outline:none;border-color:var(--a)}
.btn{padding:12px 24px;border:0;border-radius:10px;background:linear-gradient(135deg,var(--a),#6a5cff);color:#fff;font-weight:600;cursor:pointer;font:inherit;font-weight:600}

.chips{display:flex;flex-wrap:wrap;gap:10px;margin-bottom:26px}
.chip{padding:8px 16px;border-radius:999px;border:1px solid var(--line);font-size:.88rem;color:var(--muted);transition:.2s}
.chip:hover{color:#fff;border-color:var(--a)}
.chip.on{background:rgba(79,140,255,.18);border-color:var(--a);color:#fff}

.count{color:var(--muted);margin-bottom:18px;font-size:.92rem}
.grid{display:grid;grid-template-columns:repeat(3,1fr);gap:18px}
.job{background:var(--card);border:1px solid var(--line);border-radius:16px;padding:22px;display:flex;flex-direction:column;transition:transform .25s,border-color .25s}
.job:hover{transform:translateY(-4px);border-color:rgba(79,140,255,.5)}
.top{display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;gap:8px}
.tag{font-size:.7rem;font-weight:700;letter-spacing:.06em;text-transform:uppercase;padding:4px 10px;border-radius:8px;background:rgba(167,139,250,.15);color:#c9b8ff}
.remote{font-size:.72rem;font-weight:700;color:var(--ok)}
.job h3{font-size:1.1rem;margin-bottom:6px}
.job p{color:var(--muted);font-size:.9rem;margin-bottom:14px}
.skills{display:flex;flex-wrap:wrap;gap:6px;margin-bottom:16px}
.skills span{font-size:.72rem;padding:3px 9px;border-radius:6px;background:rgba(255,255,255,.06);color:#c6d0ea}
.foot{margin-top:auto;display:flex;justify-content:space-between;align-items:center;border-top:1px solid var(--line);padding-top:14px;font-size:.85rem}
.foot b{color:var(--b)}
.lvl{color:var(--muted)}
.empty{grid-column:1/-1;text-align:center;padding:50px;color:var(--muted);border:1px dashed var(--line);border-radius:16px}

section.boards{padding:60px 0}
section.boards h2{margin-bottom:6px}
.boards .sm{color:var(--muted);margin-bottom:22px}
.blist{display:grid;grid-template-columns:repeat(3,1fr);gap:14px}
.blist a{padding:16px 18px;border:1px solid var(--line);border-radius:12px;background:var(--card);transition:.2s;display:flex;justify-content:space-between}
.blist a:hover{border-color:var(--a);transform:translateY(-2px)}
.note{color:var(--muted);font-size:.8rem;margin-top:18px}
footer{border-top:1px solid var(--line);padding:26px 0;text-align:center;color:var(--muted);font-size:.85rem}

@media(max-width:900px){.grid,.blist{grid-template-columns:1fr 1fr}.filters{grid-template-columns:1fr 1fr}}
@media(max-width:600px){.grid,.blist,.filters{grid-template-columns:1fr}}
</style>
</head>
<body>

<header class="hero">
  <div class="wrap">
    <span class="badge">&#127758; 100% remote opportunities</span>
    <h1>Find your next <span class="grad">Cloud &amp; DevOps</span> remote job</h1>
    <p class="sub">Explore the most in-demand remote roles in DevOps, cloud engineering, security and automation, and the skills each one needs.</p>
    <div class="stats">
      <div><b><%= jobs.length %></b><span>Role types</span></div>
      <div><b><%= categories.length - 1 %></b><span>Categories</span></div>
      <div><b>Remote</b><span>Work from anywhere</span></div>
    </div>
  </div>
</header>

<main class="wrap">

  <!-- Filters: processed on the server by this JSP -->
  <form class="filters" method="get" action="index.jsp">
    <div>
      <label for="q">Search role or skill</label>
      <input id="q" name="q" type="text" placeholder="e.g. Kubernetes, Terraform, SRE" value="<%= esc(q) %>">
    </div>
    <div>
      <label for="cat">Category</label>
      <select id="cat" name="cat">
        <% for (String c : categories) { %>
          <option value="<%= esc(c) %>" <%= c.equals(cat) ? "selected" : "" %>><%= esc(c) %></option>
        <% } %>
      </select>
    </div>
    <div>
      <label for="level">Experience level</label>
      <select id="level" name="level">
        <% for (String l : levels) { %>
          <option value="<%= esc(l) %>" <%= l.equals(level) ? "selected" : "" %>><%= esc(l) %></option>
        <% } %>
      </select>
    </div>
    <button class="btn" type="submit">Search</button>
  </form>

  <div class="chips">
    <% for (String c : categories) {
         String href = "index.jsp?cat=" + java.net.URLEncoder.encode(c, "UTF-8"); %>
      <a class="chip <%= c.equals(cat) ? "on" : "" %>" href="<%= href %>"><%= esc(c) %></a>
    <% } %>
  </div>

  <div class="count">Showing <b><%= shown.size() %></b> of <%= jobs.length %> role types</div>

  <div class="grid">
    <% if (shown.isEmpty()) { %>
      <div class="empty">No roles match your search. <a href="index.jsp" style="color:var(--b)">Clear filters</a></div>
    <% } %>
    <% for (String[] j : shown) { %>
      <article class="job">
        <div class="top"><span class="tag"><%= esc(j[1]) %></span><span class="remote">&#9679; Remote</span></div>
        <h3><%= esc(j[0]) %></h3>
        <p><%= esc(j[5]) %></p>
        <div class="skills">
          <% for (String s : j[4].split(",\\s*")) { %><span><%= esc(s) %></span><% } %>
        </div>
        <div class="foot"><b><%= esc(j[3]) %></b><span class="lvl"><%= esc(j[2]) %> level</span></div>
      </article>
    <% } %>
  </div>

  <section class="boards">
    <h2>Where to find remote openings</h2>
    <p class="sm">Popular job boards that list remote cloud and DevOps roles.</p>
    <div class="blist">
      <% for (String[] b : boards) { %>
        <a href="<%= esc(b[1]) %>" target="_blank" rel="noopener noreferrer"><span><%= esc(b[0]) %></span><span>&rarr;</span></a>
      <% } %>
    </div>
    <p class="note">Salary figures are illustrative yearly ranges in USD for remote roles and vary by company, country and experience. Always check the live job posting.</p>
  </section>
</main>

<footer>&copy; <%= Calendar.getInstance().get(Calendar.YEAR) %> Remote Cloud &amp; DevOps Jobs &middot; Built with JSP</footer>
</body>
</html>
