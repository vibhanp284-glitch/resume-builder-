<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Resume Builder</title>
<style>
:root{--primary:#1d4ed8;--primary-dark:#1e40af;--text:#1f2937;--muted:#6b7280;--border:#dbe2ea;--bg:#eef3f8;--card:#fff;--line:#edf0f4;--btn2:#e5e7eb;--field:#fff;
box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){color-scheme:dark;--text:#e5e7eb;--muted:#9ca3af;--border:#374151;--bg:#0f172a;--card:#1e293b;--line:#334155;--btn2:#334155;--field:#0f172a;--primary:#3b82f6;--primary-dark:#2563eb}}
:root[data-theme="dark"]{color-scheme:dark;--text:#e5e7eb;--muted:#9ca3af;--border:#374151;--bg:#0f172a;--card:#1e293b;--line:#334155;--btn2:#334155;--field:#0f172a;--primary:#3b82f6;--primary-dark:#2563eb}
*{box-sizing:border-box}
body{margin:0;color:var(--text);background:var(--bg);font-family:Inter,system-ui,-apple-system,"Segoe UI",Arial,sans-serif;line-height:1.6}
.page{max-width:900px;margin:40px auto;padding:0 20px 40px}
.eyebrow{margin:0;color:var(--primary);font-size:13px;font-weight:700;letter-spacing:1.5px;text-transform:uppercase}
.header h1{margin:4px 0;font-size:42px}.subtitle{margin:6px 0 24px;color:var(--muted)}
.alert{margin-bottom:16px;padding:12px 16px;color:#991b1b;background:#fee2e2;border:1px solid #fecaca;border-radius:8px}
.builder-form{background:var(--card);border-radius:12px;box-shadow:0 12px 35px rgba(0,0,0,.08)}
.form-section{padding:26px;border-bottom:1px solid var(--line)}.form-section h2{margin:0 0 18px;font-size:19px}
.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:18px}.full{grid-column:1/-1}
label{display:flex;flex-direction:column;gap:7px;font-size:14px;font-weight:600}
input,textarea{width:100%;padding:11px 12px;color:var(--text);background:var(--field);border:1px solid var(--border);border-radius:7px;font:inherit}
input:focus,textarea:focus{border-color:var(--primary);outline:3px solid rgba(29,78,216,.18)}textarea{resize:vertical}
.btn{display:inline-flex;align-items:center;justify-content:center;min-height:42px;padding:10px 18px;border:none;border-radius:7px;font:inherit;font-weight:700;cursor:pointer;text-decoration:none}
.primary{color:#fff;background:var(--primary)}.primary:hover{background:var(--primary-dark)}.secondary{color:var(--text);background:var(--btn2)}
.builder-form>.primary{margin:24px 26px 26px}
.toolbar{display:flex;justify-content:flex-end;gap:12px;max-width:850px;margin:24px auto 16px;padding:0 16px}
.resume{max-width:850px;min-height:1100px;margin:0 auto 40px;padding:55px 65px;background:#fff;color:#1f2937;box-shadow:0 12px 35px rgba(0,0,0,.12)}
.resume-header{padding-bottom:20px;border-bottom:2px solid #1d4ed8}.resume-header h1{margin:0;color:#111827;font-size:34px;line-height:1.2}
.rtitle{margin:5px 0 12px;color:#1d4ed8;font-size:18px;font-weight:600}
.contact{display:flex;flex-wrap:wrap;gap:5px 18px;color:#6b7280;font-size:13px}
.rsec{margin-top:24px}.rsec h2{margin:0 0 8px;padding-bottom:5px;color:#1d4ed8;border-bottom:1px solid #dfe5ec;font-size:16px;letter-spacing:.8px;text-transform:uppercase}
.rsec p{margin:0;white-space:pre-line}
.hidden{display:none!important}
@media (max-width:700px){.page{margin-top:20px}.header h1{font-size:32px}.form-grid{grid-template-columns:1fr}.full{grid-column:auto}.resume{min-height:auto;margin:0;padding:35px 24px}}
@media print{@page{size:A4;margin:10mm}body{background:#fff;print-color-adjust:exact;-webkit-print-color-adjust:exact}.no-print{display:none!important}.resume{max-width:none;min-height:auto;margin:0;padding:0;box-shadow:none}}
</style>
</head>
<body>

<main class="page no-print" id="form-view">
  <header class="header">
    <p class="eyebrow">Professional profile builder</p>
    <h1>Build your resume</h1>
    <p class="subtitle">Enter your details and create a clean, print-ready resume.</p>
  </header>
  <div class="alert hidden" id="error" role="alert">Please enter your name.</div>
  <form class="builder-form" id="form" novalidate>
    <section class="form-section"><h2>Personal information</h2>
      <div class="form-grid">
        <label>Full name *<input type="text" name="name" placeholder="Jane Smith"></label>
        <label>Professional title<input type="text" name="title" placeholder="Software Developer"></label>
        <label>Email<input type="email" name="email" placeholder="jane@example.com"></label>
        <label>Phone<input type="tel" name="phone" placeholder="+1 555 123 4567"></label>
        <label>Location<input type="text" name="location" placeholder="New York, USA"></label>
        <label>LinkedIn<input type="text" name="linkedin" placeholder="linkedin.com/in/username"></label>
        <label class="full">GitHub<input type="text" name="github" placeholder="github.com/username"></label>
      </div>
    </section>
    <section class="form-section"><h2>Professional summary</h2>
      <label>Summary<textarea name="summary" rows="5" placeholder="Write a short professional summary…"></textarea></label></section>
    <section class="form-section"><h2>Education</h2>
      <label>Education<textarea name="education" rows="6" placeholder="Degree | University | 2022–2026&#10;Relevant coursework or achievements…"></textarea></label></section>
    <section class="form-section"><h2>Experience</h2>
      <label>Work experience<textarea name="experience" rows="8" placeholder="Software Developer | Company&#10;Jan 2024 – Present&#10;- Built and maintained web applications&#10;- Improved application performance"></textarea></label></section>
    <section class="form-section"><h2>Skills</h2>
      <label>Skills<textarea name="skills" rows="4" placeholder="Python, Flask, HTML, CSS, JavaScript, Docker, Git, GitHub"></textarea></label></section>
    <section class="form-section"><h2>Projects</h2>
      <label>Projects<textarea name="projects" rows="8" placeholder="Project Name&#10;- Project description&#10;- Technologies used&#10;- GitHub or live URL"></textarea></label></section>
    <button class="btn primary" type="submit">Generate Resume</button>
  </form>
</main>

<div class="hidden" id="resume-view">
  <div class="toolbar no-print">
    <button class="btn secondary" type="button" id="back">Create Another Resume</button>
    <button class="btn primary" type="button" id="print">Print / Save as PDF</button>
  </div>
  <article class="resume" id="resume"></article>
</div>

<script>
const form = document.getElementById("form");
const formView = document.getElementById("form-view");
const resumeView = document.getElementById("resume-view");
const resumeEl = document.getElementById("resume");
const errorEl = document.getElementById("error");

function el(tag, cls, text) {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text !== undefined) e.textContent = text;
  return e;
}
function section(title, text) {
  if (!text) return null;
  const s = el("section", "rsec");
  s.append(el("h2", "", title), el("p", "", text));
  return s;
}

form.addEventListener("submit", (ev) => {
  ev.preventDefault();
  const d = Object.fromEntries(new FormData(form));
  Object.keys(d).forEach(k => d[k] = String(d[k]).trim());
  if (!d.name) { errorEl.classList.remove("hidden"); window.scrollTo(0, 0); return; }
  errorEl.classList.add("hidden");

  resumeEl.replaceChildren();
  const header = el("header", "resume-header");
  header.append(el("h1", "", d.name));
  if (d.title) header.append(el("p", "rtitle", d.title));
  const contact = el("div", "contact");
  ["email", "phone", "location", "linkedin", "github"].forEach(k => { if (d[k]) contact.append(el("span", "", d[k])); });
  header.append(contact);
  resumeEl.append(header);
  [["Professional Summary", d.summary], ["Education", d.education], ["Experience", d.experience], ["Skills", d.skills], ["Projects", d.projects]]
    .forEach(([t, v]) => { const s = section(t, v); if (s) resumeEl.append(s); });

  document.title = d.name + " – Resume";
  formView.classList.add("hidden");
  resumeView.classList.remove("hidden");
  window.scrollTo(0, 0);
});

document.getElementById("back").addEventListener("click", () => {
  resumeView.classList.add("hidden");
  formView.classList.remove("hidden");
  document.title = "Resume Builder";
});
document.getElementById("print").addEventListener("click", () => window.print());
</script>
</body>
</html>