# Arch Linux Dotfiles

Bộ cấu hình cá nhân dành cho máy Arch Linux chạy **Niri + Noctalia + Foot** trên Wayland.
Kho lưu trữ được tổ chức gần với cấu trúc thư mục gốc của hệ điều hành để dễ sao chép hoặc tạo symlink.

## Thành phần

| Thành phần | Cấu hình trong kho | Chức năng |
|---|---|---|
| Niri | `home/.config/niri/config.kdl` | Wayland compositor, layout, phím tắt, window rule |
| Noctalia | `home/.config/noctalia/greeter.toml` | Cấu hình giao diện greeter |
| Foot | `home/.config/foot/foot.ini` | Terminal Wayland |
| Fastfetch | `home/.config/fastfetch/` | Thông tin hệ thống và logo tùy chỉnh |
| Zsh | `home/.zshrc` | Shell Zsh, dùng **grml zsh config** và **Starship** |
| Bash | `home/.bashrc` | Cấu hình fallback Bash |
| Neovim | `home/.config/nvim/init.lua` | Số dòng, tab, line cursor và nền trong suốt |
| Vim/Nano | `home/.vimrc`, `home/.nanorc` | Cấu hình editor |
| Environment | `home/.config/environment.d/graphics.conf` | Biến Wayland, đồ họa và Fcitx5 |
| Greetd | `etc/greetd/config.toml` | Khởi chạy Noctalia Greeter bằng greetd |
| Assets | `assets/wallpapers/`, `assets/screenshots/` | Wallpaper và ảnh minh họa |

## Cấu trúc thư mục

```text
.
├── README.md
├── home/
│   ├── .bashrc
│   ├── .zshrc
│   ├── .vimrc
│   ├── .nanorc
│   └── .config/
│       ├── environment.d/graphics.conf
│       ├── fastfetch/config.jsonc
│       ├── fastfetch/logo
│       ├── foot/foot.ini
│       ├── niri/config.kdl
│       ├── noctalia/greeter.toml
│       └── nvim/init.lua
├── etc/
│   └── greetd/config.toml
└── assets/
    ├── wallpapers/
    └── screenshots/
```

Các file trong `home/` được sao chép tương ứng vào `$HOME`. File trong `etc/` được sao chép vào `/etc` và thường cần quyền root.

## Ảnh minh họa

<p align="center">
  <img src="assets/screenshots/Noctalia-Desktop.png" alt="Desktop tổng thể" width="90%">
</p>

| Ảnh | Nội dung |
|---|---|
| <img src="assets/screenshots/desktop.png" alt="Desktop" width="420"> | Giao diện desktop chính |
| <img src="assets/screenshots/noctalia-wallpaper.png" alt="Noctalia wallpaper" width="420"> | Wallpaper và Noctalia |
| <img src="assets/screenshots/app-launcher.png" alt="Application launcher" width="420"> | Noctalia application launcher |
| <img src="assets/screenshots/clipboard.png" alt="Clipboard" width="420"> | Bộ nhớ clipboard |
| <img src="assets/screenshots/powers.png" alt="Power menu" width="420"> | Menu nguồn và phiên làm việc |
| <img src="assets/screenshots/fastfetch.png" alt="Fastfetch" width="420"> | Thông tin hệ thống Fastfetch |
| <img src="assets/screenshots/bongocat.png" alt="Bongo cat" width="420"> | Ảnh tài nguyên bongocat |

Các hình chụp nằm trong [`assets/screenshots/`](assets/screenshots/). Hình nền gốc nằm trong [`assets/wallpapers/`](assets/wallpapers/).

# Gói cần cài

Chạy lệnh sau trên Arch Linux:

```bash
sudo pacman -Syu
```

## Gói bắt buộc cho desktop

```bash
sudo pacman -S --needed \
  niri noctalia noctalia-greeter greetd \
  foot fastfetch \
  fcitx5 fcitx5-gtk fcitx5-qt \
  pipewire pipewire-pulse wireplumber \
  ttf-jetbrains-mono-nerd
```

- `niri`: compositor/desktop chính.
- `noctalia`: desktop shell cung cấp bar, launcher, control center, clipboard, session và wallpaper board.
- `noctalia-greeter`: giao diện đăng nhập dùng bởi greetd.
- `greetd`: quản lý greeter ở cấp hệ thống.
- `foot`: terminal Wayland.
- `fastfetch`: hiển thị thông tin hệ thống.
- `fcitx5`, `fcitx5-gtk`, `fcitx5-qt`: bộ gõ tiếng Việt và tích hợp GTK/Qt.
- `pipewire`, `pipewire-pulse`, `wireplumber`: âm thanh và điều khiển PipeWire.
- `ttf-jetbrains-mono-nerd`: font đã khai báo trong Foot và hỗ trợ Nerd Font icons.

## Shell Zsh: grml và Starship

Zsh được thiết kế để sử dụng **cấu hình mặc định của grml**, cài bằng Pacman:

```bash
sudo pacman -S --needed zsh zsh-grml-config starship
```

Sau đó đặt Zsh làm shell đăng nhập:

```bash
chsh -s /usr/bin/zsh
```

Cấu hình `home/.zshrc` thực hiện hai việc:

1. Dùng cấu hình `zsh-grml-config` của hệ thống.
2. Tắt prompt mặc định của grml bằng `prompt off` rồi khởi tạo theme **Starship** bằng `starship init zsh`.

Gói Zsh/Starship tùy chọn trong dotfile:

```bash
sudo pacman -S --needed \
  zsh-autosuggestions zsh-syntax-highlighting \
  figlet lolcat fortune-mod cowsay translate-shell
```

Các alias trong `.zshrc` chỉ được tạo khi chương trình tương ứng tồn tại, nên thiếu package phụ sẽ không làm shell bị lỗi.

## Gói ứng dụng và tiện ích

Package dưới đây khớp với phím tắt hoặc ứng dụng trong Niri:

```bash
sudo pacman -S --needed \
  firefox nautilus gnome-console \
  neovim vim nano \
  brightnessctl playerctl \
  btop cava
```

- `firefox`: phím `Mod+B`.
- `nautilus`: phím `Mod+E`.
- `gnome-console`: gói cung cấp `kgx`; phím `Mod+Return`.
- `brightnessctl`, `playerctl`: tiện ích điều khiển media/độ sáng tương ứng.
- `neovim`, `vim`, `nano`: editor được cấu hình trong kho.
- `btop`, `cava`: tiện ích dòng lệnh tùy chọn.

Package bổ sung có thể cần tùy GPU:

```bash
sudo pacman -S --needed mesa libva-mesa-driver
```

# Cài đặt

> **Cảnh báo:** Hãy sao lưu các dotfile hiện có trước khi ghi đè. Cấu hình này dùng tên máy, layout bàn phím và phần cứng cụ thể; kiểm tra lại Niri trước khi đăng nhập bằng nó.

## 1. Sao lưu cấu hình hiện tại

```bash
mkdir -p ~/.dotfiles-backup
cp -a ~/.bashrc ~/.zshrc ~/.vimrc ~/.nanorc ~/.config ~/.dotfiles-backup/ 2>/dev/null || true
```

## 2. Cài bằng symlink

Cách khuyến nghị là tạo liên kết từ `$HOME` về kho, giúp thay đổi được lưu trực tiếp vào Git:

```bash
cd ~/Arch-dotfile

ln -sfn "$PWD/home/.bashrc" ~/.bashrc
ln -sfn "$PWD/home/.zshrc" ~/.zshrc
ln -sfn "$PWD/home/.vimrc" ~/.vimrc
ln -sfn "$PWD/home/.nanorc" ~/.nanorc
ln -sfn "$PWD/home/.config" ~/.config
```

> `ln -sfn ~/.config` sẽ thay `~/.config` thành symlink khi thư mục đã tồn tại. Dùng cẩn thận vì nó có thể che toàn bộ cấu hình khác. Cách an toàn hơn với máy mới là sao chép từng thư mục:

```bash
mkdir -p ~/.config
for app in environment.d fastfetch foot niri noctalia nvim; do
    ln -sfn "$PWD/home/.config/$app" ~/.config/$app
done
```

## 3. Hoặc sao chép trực tiếp

```bash
cd ~/Arch-dotfile
cp -a home/. "$HOME"
```

Lệnh này ghi đè các dotfile trùng tên. Chỉ dùng sau khi đã sao lưu.

## 4. Cấu hình greetd

Kiểm tra lại file trước khi cài:

```bash
cat etc/greetd/config.toml
```

Sau đó sao chép vào hệ thống:

```bash
sudo install -Dm0644 etc/greetd/config.toml /etc/greetd/config.toml
sudo systemctl enable --now greetd
```

Greeter chạy dưới tài khoản `greeter`. Nếu user hoặc nhóm quyền khác trên máy, chỉnh mục `user` trong `/etc/greetd/config.toml` cho phù hợp.

Noctalia Greeter còn có cấu hình riêng:

```bash
mkdir -p ~/.config/noctalia
ln -sfn "$PWD/home/.config/noctalia/greeter.toml" ~/.config/noctalia/greeter.toml
```

# Cấu hình Niri

## Khởi động

Thêm Niri vào session đăng nhập hoặc khởi chạy bằng Display Manager phù hợp. Với greetd, `niri` có thể được đưa vào cấu hình session; greeter tùy thuộc package `noctalia-greeter`.

Niri tự khởi động:

- Fcitx5: `fcitx5 -d`
- Noctalia daemon: `noctalia --daemon`

## Phím tắt chính

| Phím | Hành động |
|---|---|
| `Mod+T` | Mở Foot |
| `Mod+Return` | Mở GNOME Console (`kgx`) |
| `Mod+B` | Mở Firefox |
| `Mod+E` | Mở Nautilus |
| `Mod+Space` | Mở Noctalia Launcher |
| `Mod+S` | Mở Control Center |
| `Mod+Shift+C` | Mở Clipboard |
| `Mod+P` | Mở Session Board |
| `Mod+Shift+W` | Mở Wallpaper Board |
| `Alt+Tab` | Mở Noctalia Window Switcher |
| `Mod+H/J/K/L` | Điều hướng cửa sổ/số cột |
| `Mod+Ctrl+H/J/K/L` | Di chuyển cửa sổ/cột |
| `Mod+F` | Maximize cột |
| `Mod+Shift+F` | Toàn màn hình cửa sổ |
| `Mod+V` | Chuyển cửa sổ floating/tiling |
| `Print` | Chụp bằng Noctalia/Niri screenshot UI |
| `Mod+Shift+E` | Hiện hộp thoát Niri |
| `Mod+Esc` | Tạm khóa phím tắt toàn cục |

`Mod` mặc định là **Super/Windows**.

# Cấu hình Fastfetch

Fastfetch đọc logo tại:

```text
~/.config/fastfetch/logo
```

Nếu dùng symlink từng thư mục, cấu hình hoạt động như repo. Chạy thử:

```bash
fastfetch --config ~/.config/fastfetch/config.jsonc
```

# Cấu hình Foot

Foot đang sử dụng:

- Font: `JetBrainsMono Nerd Font Mono`, size 11
- Cursor underline và nhấp nháy
- Alpha nền: `0.6`
- Cơ chế màu `alpha-mode=matching`

Kiểm tra cấu hình:

```bash
foot --check-config -c ~/.config/foot/foot.ini
```


```bash
systemctl --user daemon-reload
```

# Kiểm tra cấu hình

```bash
# Kiểm tra Niri
niri validate -c ~/.config/niri/config.kdl

# Kiểm tra shell và Lua
bash -n ~/.bashrc
zsh -n ~/.zshrc
luac -p ~/.config/nvim/init.lua

# Kiểm tra Fastfetch và Foot
fastfetch --config ~/.config/fastfetch/config.jsonc --pipe >/dev/null
foot --check-config -c ~/.config/foot/foot.ini

# Kiểm tra greetd khi chạy trên máy thật
sudo systemd-analyze verify /usr/lib/systemd/system/greetd.service
```

# Cập nhật hoặc tùy biến

## Thay terminal mặc định

Tìm dòng trong `home/.config/niri/config.kdl`:

```kdl
Mod+T hotkey-overlay-title="Open a Terminal: Foot" { spawn "foot"; }
```

Sửa `foot` thành terminal thực tế đã cài.

## Thay ứng dụng

Sửa các phím `Mod+B`, `Mod+E`, `Mod+Return` trong phần `binds` của cấu hình Niri.
Sau đó chạy:

```bash
niri validate -c ~/.config/niri/config.kdl
niri msg action reload-config
```

# Xử lý sự cố

## Zsh vẫn dùng cấu hình cũ

```bash
rm -f ~/.zcompdump
exec zsh
```

Nếu prompt Starship không xuất hiện:

```bash
which starship
starship preset default
```

Sau đó chạy `exec zsh`.

## Thiếu plugin Zsh

Các dòng plugin trong `.zshrc` kiểm tra file trước khi source. Cài lại package nếu cần:

```bash
sudo pacman -S --needed zsh-autosuggestions zsh-syntax-highlighting
```

## Thiếu icon hoặc font trong Fastfetch/Foot

Cài lại Nerd Font:

```bash
sudo pacman -S --needed ttf-jetbrains-mono-nerd
fc-cache -fv
```

## Noctalia không khởi động

```bash
pkill -x noctalia 2>/dev/null || true
noctalia --daemon
```

Sau đó xem trạng thái/log bằng:

```bash
noctalia --help
journalctl --user -xe
```

## Greetd không đăng nhập

```bash
sudo systemctl status greetd
sudo journalctl -u greetd -b
```

Kiểm tra đường dẫn `/usr/bin/noctalia-greeter-session`, cấu hình `/etc/greetd/config.toml` và quyền truy cập tài khoản `greeter`.

# License

Dotfile cá nhân; có thể sao chép và chỉnh sửa cho máy của bạn. Không lưu mật khẩu, khóa SSH hoặc dữ liệu bí mật trong kho này.

