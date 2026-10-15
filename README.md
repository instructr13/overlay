# isr overlay

Gentoo Linux overlay by instructr13

## Installing

Ensure [`app-eselect/eselect-repository`](https://packages.gentoo.org/packages/app-eselect/eselect-repository) and run:

```
# eselect repository add isr git https://github.com/instructr13/overlay.git
# emerge --sync isr
```

## Development

Install dev tools:

- [`dev-util/pkgcheck`](https://packages.gentoo.org/packages/dev-util/pkgcheck)
- [`dev-util/pkgdev`](https://packages.gentoo.org/packages/dev-util/pkgdev)


```
$ pkgdev manifest -f # Rebuild manifest
$ pkgcheck scan --net # Check packages

$ pkgdev commit --signoff # Commit automatically
```

