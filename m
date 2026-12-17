Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500084;
	b=jKqM4COqZIdB82gjccZYWAiTqeqSeRMX8Uk0h5ekqjdVqAI0LAGo3oEEVbUSRO/9yb27
	 zFZ3cJ4ppjssLq5nNvOx1CyBip1G2p3jSHlqCsY2zhZzSnHrmmbyQnXMbhKKqrthi4oY0
	 4p1z4CJcrYCrJRKjB9/yfYupDGT8WP6IJlQDEq0RhX/pVcFINOU+mntt5JM20zZjWln1h
	 NBZ1zSXt1ruv6UJvh7ycXE2ZWiIJInymzctqXogrWMKjXDuBnmy6l0xLdeqrSjc99qLbi
	 FsQyRuiIUUMANoS6pxs7k5dVu9QRUq82rTp59gwxZ+GDoU1nAOKkcBzXliy8CD/w6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500084;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=aTcpbX8JQ/fKxhhx1zLvfUoKv7wskUp0iMxJLSyi/sI=;
	b=kx09GYmLN6lbh2pDTXBC/KQHWoCv1IR8C8B8BhIk+FfbnE1JT/PYAGr1eZixpPMeE37t
	 YHgiedFU3ezY9R9TybtsX3X1KkFo0bQDJOofsVCy1rjLqSZ5v3wUYvukaJe+XKaq41ldy
	 6TWlDHZxyTdlCQLKXWnrvO6kO4pJnf9n3fxFsiId3W0zkaf0N+CqyRFwiQjdu9+Q9p6pL
	 pYtYzlaxFzSG4dPXvu9oVWP5O9IThX3zaSCrxc/FPDSYp8Xoem9UlH20DlSh80k6PKbSY
	 54frLdJjgmsUA9/IbkrGcrCDnGLA4Nzb5LYhgp9hDW7jC0EpImRRKAJ2GABV7WpG2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=u4BmoWIW;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2B6606A329;
	Thu, 17 Dec 2026 09:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=u4BmoWIW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=aTcpbX8JQ/fKxhhx1zLvfUoKv7wskUp0iMxJLSyi/sI=; b=u4BmoWIW9FXkdqY5qXRug+t32w
	7iWKtWlHwZAEqk8cSnLN6F10VfdKNEdSQxQwdnuiFC1zW9VHak5bfe2LlTF2s+MdT2vBQYLaB8CMr
	z28SQ2YTw94oPfjvQzYWEEp9bS8uTQ6c3Fh13vmWW6lLRCAcz2UqfSbQrjL5nDARjeVL2emvdvmDJ
	q5DqPSATwJxbuaLuv7gxuxfYCcu0xkLbAvkahClYAvkBNzUAeGwGTMHaV+TqlMgiXHg/SydImHXeH
	ROwblmroomAezryj+7oZIirlktanowBKxPJ9pj7Iew7cdSy/WHNjFAaF9RnZGXLQ4EiBSMSkRG9H4
	NbRTqSgg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
 Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Date: Thu, 17 Dec 2026 10:34:34 +0100
Message-ID: <sLQQKxCCQ_iefslWSo6VZw@sntech.de>
In-Reply-To: <20261216135757.2179563-5-weihong.guan@gmail.com>
References:
 <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-5-weihong.guan@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Mittwoch, 16. Dezember 2026, 14:57:57 Mitteleurop=C3=A4ische Normalzeit =
schrieb Weihong Guan:
> The YourLand CodeBook is a 14-inch laptop built around the Rockchip
> RK3588. Add a devicetree for it, covering:
>=20
> - two RK806 PMICs on SPI2
> - CPU DVFS, the GPU and the NPU
> - 1920x1080 eDP panel on eDP1 with PWM backlight, HDMI0 with audio
> - NVMe on PCIe 3.0 x4, eMMC, microSD, SPI NOR flash
> - AP6275S Wi-Fi (SDIO) and Bluetooth (UART1)
> - ES8326 audio codec: headphones, speakers through an amplifier,
>   internal and headset microphones
> - an internal USB 2.0 hub on USB host 1 for the keyboard, touchpad and
>   both USB-A ports; the camera on USB host 0
> - HYM8563 RTC, lid switch, 12 V jack detection, charge LEDs
>=20
> The PMICs' rails are Rockchip's dual-RK806 setup, as on the RK3588
> EVB1; the machine's vendor devicetree takes them from the same file of
> Rockchip's BSP (rk3588-rk806-dual.dtsi).
>=20
> The eDP panel's 141 MHz pixel clock needs V0PLL at 2256 MHz: from the
> CPLL the VOP gets 136.36 MHz, a 58.08 Hz refresh.
>=20
> The battery charger, fuel gauge and USB-C PD controller are left for
> later.
>=20
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/Makefile         |    1 +
>  .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
>  2 files changed, 1395 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook=
=2Edts
>=20
> diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/=
rockchip/Makefile
> index 175c788e69..a740bb42e1 100644
> --- a/arch/arm64/boot/dts/rockchip/Makefile
> +++ b/arch/arm64/boot/dts/rockchip/Makefile
> @@ -237,6 +237,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-toybrick-x0.d=
tb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-turing-rk1.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-vicharak-axon.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-vicharak-vaaman2.dtb
> +dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-yourland-codebook.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-youyeetoo-yy3588.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588s-armsom-sige7s.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588s-coolpi-4b.dtb
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts b/=
arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts
> new file mode 100644
> index 0000000000..57e1d1632d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts
> @@ -0,0 +1,1394 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * YourLand CodeBook, a 14-inch laptop built around the Rockchip RK3588
> + */
> +
> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/input/input.h>
> +#include <dt-bindings/input/gpio-keys.h>
> +#include <dt-bindings/leds/common.h>
> +#include <dt-bindings/pinctrl/rockchip.h>
> +#include <dt-bindings/soc/rockchip,vop2.h>
> +#include "rk3588.dtsi"
> +
> +/ {
> +	model =3D "YourLand CodeBook";
> +	compatible =3D "yourland,codebook", "rockchip,rk3588";
> +
> +	aliases {
> +		mmc0 =3D &sdhci;
> +		mmc1 =3D &sdmmc;
> +		mmc2 =3D &sdio;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial2:1500000n8";
> +	};
> +
> +	backlight: backlight {
> +		compatible =3D "pwm-backlight";
> +		enable-gpios =3D <&gpio4 RK_PB5 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&bl_en>;
> +		pwms =3D <&pwm15 0 25000 0>;
> +	};
> +
> +	/* The charge indicator by the power jack, white and green */

please drop comments that don't add value.
The nodes below contain all the necessary information the comment
provides.

> +	charge-leds {
> +		compatible =3D "gpio-leds";
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&led_charging_pin>, <&led_full_pin>;
> +
> +		led-charging {
> +			color =3D <LED_COLOR_ID_WHITE>;
> +			function =3D LED_FUNCTION_CHARGING;
> +			gpios =3D <&gpio3 RK_PD4 GPIO_ACTIVE_HIGH>;
> +			default-state =3D "off";
> +		};
> +
> +		led-full {
> +			color =3D <LED_COLOR_ID_GREEN>;
> +			function =3D LED_FUNCTION_CHARGING;
> +			gpios =3D <&gpio3 RK_PD3 GPIO_ACTIVE_HIGH>;
> +			default-state =3D "off";
> +		};
> +	};
> +
> +	/*
> +	 * The 12 V jack: it powers the system and charges the battery on a
> +	 * path of its own, beside the USB-C's charger. Its detect is GPIO0_D1,
> +	 * low.
> +	 */

in contrast, this provides additional information, keep it

> +	dc-in {
> +		compatible =3D "gpio-charger";
> +		charger-type =3D "mains";
> +		gpios =3D <&gpio0 RK_PD1 GPIO_ACTIVE_LOW>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&dc_det>;
> +	};
> +
> +	/* The lid's hall sensor: low with the lid shut */

again not providing additional information

> +	gpio-keys {
> +		compatible =3D "gpio-keys";
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&lid_switch>;
> +
> +		switch-lid {
> +			label =3D "Lid";
> +			gpios =3D <&gpio0 RK_PD2 GPIO_ACTIVE_LOW>;
> +			linux,input-type =3D <EV_SW>;
> +			linux,code =3D <SW_LID>;
> +			debounce-interval =3D <20>;
> +			wakeup-source;
> +			wakeup-event-action =3D <EV_ACT_DEASSERTED>;
> +		};
> +	};
> +
> +	hdmi0-con {
> +		compatible =3D "hdmi-connector";
> +		hdmi-pwr-supply =3D <&vcc5v0_hdmi0>;
> +		type =3D "a";
> +
> +		port {
> +			hdmi0_con_in: endpoint {
> +				remote-endpoint =3D <&hdmi0_out_con>;
> +			};
> +		};
> +	};
> +
> +	/* VBUS of the internal USB camera on USB host 0 */

again not providing additional information - you get the idea,
so I'll not comment on the rest :-)

Rest of the dts looks ok.


Heiko


