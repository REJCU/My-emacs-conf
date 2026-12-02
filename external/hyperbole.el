;;; ...  -*- lexical-binding: t -*-
(use-package hyperbole
  :ensure t
  )

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("0cc70543214e5133e0eb479a01e57128a4f3e62195ca9073dffe90c8a57519e1"
     "2f8af2a3a2fae6b6ea254e7aab6f3a8b5c936428b67869cef647c5f8e7985877"
     "d12b1d9b0498280f60e5ec92e5ecec4b5db5370d05e787bc7cc49eae6fb07bc0"
     "e1df746a4fa8ab920aafb96c39cd0ab0f1bac558eff34532f453bd32c687b9d6"
     "01a9797244146bbae39b18ef37e6f2ca5bebded90d9fe3a2f342a9e863aaa4fd"
     "0325a6b5eea7e5febae709dab35ec8648908af12cf2d2b569bedc8da0a3a81c1"
     "d481904809c509641a1a1f1b1eb80b94c58c210145effc2631c1a7f2e4a2fdf4"
     "05f1ee9db2c66cd715ab6d36ff949386c47dfff91a7df1f203d015b3ea304dbb"
     "953a4391d91a93ac734777a53001d1b514c22c4b7233c932ae029a5b01cdf3f7"
     "2dd2fe7575d76094652d9e04de604db1cd1cdf1582e1494bc646b2a6e402afb0"
     "bb18b6d5982beeb76a37ced9211e972f84e8e76af9579456aa8cef794ae0bcb9"
     "4594d6b9753691142f02e67b8eb0fda7d12f6cc9f1299a49b819312d6addad1d"
     "9d5124bef86c2348d7d4774ca384ae7b6027ff7f6eb3c401378e298ce605f83a"
     "e8bd9bbf6506afca133125b0be48b1f033b1c8647c628652ab7a2fe065c10ef0"
     "c20728f5c0cb50972b50c929b004a7496d3f2e2ded387bf870f89da25793bb44"
     "b273cc6a1d492660fff886a3cae1f00d5fd2d53b55fb374a21a14afd74fdec92"
     "b5fd9c7429d52190235f2383e47d340d7ff769f141cd8f9e7a4629a81abc6b19"
     "e4a702e262c3e3501dfe25091621fe12cd63c7845221687e36a79e17cf3a67e0"
     "fffef514346b2a43900e1c7ea2bc7d84cbdd4aa66c1b51946aade4b8d343b55a"
     "576ed62a547dc6a1268735de27a32c44b15d9f2d729e491a3fc9a401037da180"
     "13096a9a6e75c7330c1bc500f30a8f4407bd618431c94aeab55c9855731a95e1"
     "21d2bf8d4d1df4859ff94422b5e41f6f2eeff14dd12f01428fa3cb4cb50ea0fb"
     "f64189544da6f16bab285747d04a92bd57c7e7813d8c24c30f382f087d460a33"
     "9e5e0ff3a81344c9b1e6bfc9b3dcf9b96d5ec6a60d8de6d4c762ee9e2121dfb2"
     "e622620e5f31216fd71e492fc1476e1fe7c21b8dc5811bf9e640c4b1fd6cfac1"
     "10e330880269244ae45ae9e02fe6f55766da9e15036e7c7f07d7ce228195deb5"
     "967c23e9ba179b80560774419f081df22e7674aac23c5c550b817e4a1ce7d058"
     "d2ab3d4f005a9ad4fb789a8f65606c72f30ce9d281a9e42da55f7f4b9ef5bfc6"
     "745f8c882e6edae45476e93f7b47c5bd4a4dc98c65494672ddcd291359935a3a"
     "8899e88d19a37d39c7187f4bcb5bb596fba990728ef963420b93e2aea5d1666a"
     "3aa51468052c1e3e21dd41a3fa40c0161e07ca600683e3d96f1bca70f36749e2"
     "3b2ae1d19f5843cdc5833266b76e6367744932d96c5ddd713ede9797a2bd93fe"
     "daa27dcbe26a280a9425ee90dc7458d85bd540482b93e9fa94d4f43327128077"
     default))
 '(display-line-numbers-type 'relative)
 '(elfeed-feeds
   '("https://www.radleylewis.com/feed.xml"
     "https://nullprogram.com/feed/"
     "https://planet.emacslife.com/atom.xml"
     "https://www.abc.net.au/news/feed/1948/rss.xml") t)
 '(eww-search-prefix "http://degoog.rye/nojs/search?q=")
 '(global-display-line-numbers-mode t)
 '(menu-bar-mode nil)
 '(org-agenda-files
   '("/home/rye/UNI/Information-Sec/Pracs/week5prac.org"
     "/home/rye/UNI/Information-Sec/assessment/Assessment 3 - Practical Portfolio (Learning Journal)/week4LearningJournal.org"
     "/home/rye/UNI/Information-Sec/Pracs/week4prac.org"
     "/home/rye/UNI/External-Assessment/Galaxy/GalaxyAssignment/20261008T125444--checklist__programming.org"
     "/home/rye/Documents/notes/20261010T095858--info-sec-2026s3-midterm-test__uni.org"
     "/home/rye/UNI/Des-Think-3/Prac/week4-living-the-scrum-sprint-pilot.org"
     "/home/rye/org/emacsstuff.org" "/home/rye/org/todo.org"))
 '(package-selected-packages
   '(anti-zenburn-theme au-themes avy cape catppuccin-theme cmake-mode
			company consult corfu counsel dashboard denote
			direnv docker doom-modeline doom-themes
			easysession eat ef-themes elfeed elpher
			embark-consult emms eradio evil
			exec-path-from-shell flycheck forge ghostel
			gruber-darker-theme hyperbole ivy
			kanagawa-themes magit marginalia markdown-mode
			markdown-ts-mode melpa-upstream-visit meow
			moe-theme multiple-cursors
			nerd-icons-completion nerd-icons-corfu
			nerd-icons-dired nix-mode nix-ts-mode olivetti
			orderless org pet projectile radio ripgrep
			rust-mode solarized-theme solo-jazz-theme
			swiper terminal-colors treesit-auto
			typst-ts-mode vertico-posframe zenburn-theme))
 '(package-vc-selected-packages
   '((terminal-colors :url
		      "https://github.com/jamescherti/terminal-colors.el")
     (au-themes :url "https://github.com/szymonwilczek/au-themes")
     (foxglove-themes :url
		      "https://gitlab.com/vegasharmon/foxglove-themes")))
 '(safe-local-variable-values '((lexical . t)))
 '(tool-bar-mode nil)
 '(warning-suppress-types '((use-package))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
