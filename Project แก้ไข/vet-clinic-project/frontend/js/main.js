/** ฟังก์ชันช่วยแสดงข้อความผิดพลาด */
function showErr(el, err) {
  if (!el) return;
  el.style.display = "block";
  el.textContent = err.message || String(err);
}

function hideErr(el) {
  if (!el) return;
  el.style.display = "none";
  el.textContent = "";
}

function badgeClass(status) {
  if (status === "confirmed") return "badge-ok";
  if (status === "cancelled") return "badge-cancel";
  return "badge-pending";
}

function badgeText(status) {
  if (status === "confirmed") return "ยืนยันแล้ว";
  if (status === "cancelled") return "ยกเลิก";
  return "รอยืนยัน";
}

window.VetUi = { showErr: showErr, hideErr: hideErr, badgeClass: badgeClass, badgeText: badgeText };
