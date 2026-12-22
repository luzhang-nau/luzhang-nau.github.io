// 仅把当前宽度放不下的栏目移入折叠菜单。
const nav = document.querySelector('#site-nav');
const visible = nav.querySelector('.visible-links');
const more = nav.querySelector('button');
const menu = document.querySelector('#more');
const follow = document.querySelector('.author__urls-wrapper button');
const contacts = document.querySelector('#contacts');

function toggle(button, open) {
  button.setAttribute('aria-expanded', String(open));
  button.classList.toggle('open', open);
  if (button === more) {
    menu.classList.toggle('hidden', !open);
    more.classList.toggle('close', open);
  } else {
    contacts.classList.toggle('open', open);
  }
}

function fitNavigation() {
  toggle(more, false);
  toggle(follow, false);
  visible.append(...menu.children);
  more.classList.add('hidden');
  if (visible.offsetWidth > nav.clientWidth) {
    more.classList.remove('hidden');
    while (visible.children.length > 1 &&
           visible.offsetWidth > nav.clientWidth - more.offsetWidth - 30) {
      menu.prepend(visible.lastElementChild);
    }
  }
  more.setAttribute("count", menu.children.length);
  const top = nav.closest(".masthead").offsetHeight + "px";
  document.body.style.paddingTop = top;
  document.querySelector(".sidebar").style.paddingTop = follow.offsetWidth ? "" : top;
}

for (const button of [more, follow]) {
  button.addEventListener('click', () => {
    toggle(button, button.getAttribute('aria-expanded') !== 'true');
  });
}
document.addEventListener('click', event => {
  if (!nav.contains(event.target)) toggle(more, false);
  if (!follow.parentElement.contains(event.target)) toggle(follow, false);
});
document.addEventListener('keydown', event => {
  if (event.key === 'Escape') {
    for (const button of [more, follow]) {
      if (button.classList.contains('open')) button.focus();
      toggle(button, false);
    }
  }
});
fitNavigation();
new ResizeObserver(fitNavigation).observe(nav);
const footer = document.querySelector('.page__footer');
new ResizeObserver(() => {
  document.body.style.marginBottom =
    footer.getBoundingClientRect().height + parseFloat(getComputedStyle(footer).marginTop) + 'px';
}).observe(footer);
