Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840396;
	b=kz/Wt0phFqSQUYrCUYjtDEgmCtslj12dcatX/cg7Vfxxa6TqQZaCsuaSF4bFaeutrcZa
	 r0MGo1EFuPMPkZxolv1kfrlDW+7T6/du/JiV6oX2g6Djo6n4kaGizWqB2vvA8SSwABpIJ
	 oO7QYDU1FyfuvZucMU9qO3DeE0DGQN/QKiQqVq7ve1R+OZUaTnHkKWmijtk0UANTvzr3t
	 7COaa528Z245Ps1rsKYBrHqvCw/hP0dvh4XOqMdku+o0I++fmrk0h5TwdExo9YLZBDE0h
	 UTmCJzkWSruWG9XcWOAnNNy81AH7XxU/UvV8X7nP8iUzGWoxJGl4srPHwShjx+8NGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/t/IYn3Vp96X+CgzF96MJeNSZT8ivAQBJhw85nU01sA=;
	b=AWFpPnu6aYesBL/s4r1R68XOkI8ftMiQLuaqmNU2ruVEDM052vDsgsAnV0pYvFot/BYy
	 ZCcRh+KluascCRI8Mc/ujJlP99JpFJLznzB5o3MgbElm/iXib/qv9xi6n2Kp3q86Ke7xT
	 G7eHwgWdldl73uJxhAfWqyE8moqStazuBFQc7TDdrLYHjTcXjDhvRqSotYmVjBEsJ386i
	 6b27NJqS8OlG2/WHcq5sc77Lnho2cU3fXauipZQpzDF7Py7TNm/ZjoXVKTsZI4PcRxZRi
	 qyw9EaBQ7lMsErLF46TVSPhcRTw0GvZXUDqMsb7JPsvuQQYkgk1bdXqu6mSZZ5PCCEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltxOMwee;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FA8606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 18:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltxOMwee
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so326393e0c.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 10:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840395; x=1797445195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/t/IYn3Vp96X+CgzF96MJeNSZT8ivAQBJhw85nU01sA=;
        b=ltxOMweey7AyD0OH4qIRClfCTIuybqQMHU+nOh/w7EHEz74mhhs4u8OyUvsJn3IXsy
         rFmw0qDI9Ii6C/sxoug9MlwWCbJYNki6DBX35stKl36A55B86oeAjUtH9uFmZ72oMvQ5
         t3ICJ6DN7ayioo8HbnatSxwFdlIMnK8rq7gJrSnsgC+qRdjtJ/h5kTGZnBhdiKY+G2vN
         AboPTnrgjNeqEii2xpfLM9uTl/CQkjnLA8UQRQ0D9aJsXdcn4qi+y8yLUN33uqhOX0WC
         QKBS+GJ8/FqnzgDbfJI4AtjaunRusrXUsb2xfmHohvSdX8fS/WaQTXCCJ0iudhBqkseT
         PYmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840395; x=1797445195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/t/IYn3Vp96X+CgzF96MJeNSZT8ivAQBJhw85nU01sA=;
        b=JiL2MlcSRJth6swycHQ83Kmt0DLEWAv4JY7hIs9cnTM3mkaMS8+17NElQ2PG8MyXhs
         63Y4I3W1ds26eBJVdfadIn+CZiatdWkKB5yeQXGbHfFVxIiPX5FcS1e8Gsgi8ziJoPkI
         4TdzLsqZ4RYcbntdhLkwohXDjDR0dycG1K0chKxm0d6Xgkdq+jYGEPXrzZpS8WBiPB/W
         Jf11QvmAnDiRpUnXpytz3R6u0DCzPY5qlyCEcL5fUbAXJPHJxHpoyMwvL7sZ1eoF6499
         c6/d64kQVCf4UHvrrV2gUG8W3pHm0IklF7Sb3JG7AAF5E9WakX3KN8XdVsE1ipgWr+47
         dzlg==
X-Gm-Message-State: AB4q+uE/yZrBQPhi5P6na962YY1bmnjY2iLTx7inKsHGvJASRUUEMwRC
	o2YCdQXMvdZ8/MFZo9qQMp8SA3LuJj1F76kT9460vZ0fBloTxJfYjQ1G6cEzEujU
X-Gm-Gg: AZFdTZfAf1y6ZX2gnC6upO5jTxAUZdvwCBIQWoFvz9majhnAXYsmtyq4KMZQeBSHYh4
	u8RMNUit2OWAMC7wb5y3C/rUYJ97BwxXfnG65rxyc8Btwkja69o85PnEgWwYjvBZRFaO+Bkt3fh
	Z02/HWPLUVo6I2OCwsocF3eCm3jlUuRZpmDj/AH40BzI3mQwoBXpFsrIAcUtZTg51l1a6/2lJqA
	bleBC0Cm0FWveKyWrwll1uLnfY09df0c8c8X17LQNzXY69EXK7V/efnE7Mo5MA97ia4swuLFZfz
	XPosX5l5tfHLsGQJ7fxi5i0yGRuHVh295K8xc58jrdpoOJOOIfSjec45rSeh8F9tD8Jrn8CgRj8
	oJ2+YIBW6Dt4k0lK00B+gc3RHPEZ20ThphWqoMVbzXjxwdmCbGjG1z5sYRquya3YMYgGzNiGVvv
	xrCY9dleb94RTYErAezCB51hH2qMk2GZoqI8/QjlYLtCMnOXrTAWipQ/96ZqwYsi6bUX6PYiVy4
	lTFSP1twy7BMDbU7Outnxo0l+VOZBd5FF+oXcIRgv6rtKzf231/9IMmSMRN9Ewju3rub0YD2xyu
	+A5/nenITQ1g8vXWAK2q4vASRyyvaOFiq2R1SiN3DNf/lqsZZO2Eu/ZMzl3LajXTvY4ECQvclxH
	XNNsd/B/tiE+hscNpk/JLKd84u0SQ1+Zo75e6bTLikqvyWWrOuZHBbUg=
X-Received: by 2002:a05:6122:628b:b0:5dd:bc1:93da with SMTP id 71dfb90a1353d-5f053339547mr1397151e0c.17.1796840394983;
        Wed, 09 Dec 2026 10:19:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1071459e0c.8.2026.12.09.10.19.53
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:19:54 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Wed,  9 Dec 2026 13:19:45 -0500
Message-ID: <20261209181945.3216459-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

discov_off() queues set_discoverable_sync() with no pending command,
which since the commit below fails the mgmt_pending_listed() check and
returns -ECANCELED. HCI_DISCOVERABLE is cleared and New Settings is
emitted, but Write Scan Enable is never sent, so the controller keeps
Inquiry Scan enabled and remains discoverable once the timeout expires.

Queue a dedicated callback which updates the discoverable state without
depending on a pending command.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 .../boot/dts/qcom/monaco-arduino-monza.dts    | 64 +++++++++++++-
 .../boot/dts/spacemit/k1-bananapi-f3.dts      | 17 ++++
 .../boot/dts/thead/th1520-beaglev-ahead.dts   | 84 +++++++++++++++++++
 net/bluetooth/mgmt.c                          |  7 +-
 4 files changed, 166 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..f24a87bd7cbf 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -178,6 +178,40 @@ vreg_nvme: regulator-3p3-m2 {
 		enable-active-high;
 		startup-delay-us = <20000>;
 	};
+
+	wireless-lga-connector {
+		compatible = "qcom,pcie-m2-1418-lga-connector",
+			     "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vdc_3v3>;
+		vpcie1v8-supply = <&vdc_1v8>;
+		w-disable1-gpios = <&tlmm 56 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 55 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&nfa725b_default_state>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/* WiFi/PCIe */
+			port@0 {
+				reg = <0>;
+
+				lga_pcie_ep: endpoint {
+					remote-endpoint = <&pcie_ep>;
+				};
+			};
+
+			/* Bluetooth/UART */
+			port@3 {
+				reg = <3>;
+
+				lga_uart_ep: endpoint {
+					remote-endpoint = <&uart10_ep>;
+				};
+			};
+		};
+	};
 };
 
 &cci1 {
@@ -541,6 +575,22 @@ pcie@0,0 {
 		ranges;
 		reg = <0x010000 0x00 0x00 0x00 0x00>;
 
+		pcie@1,0 {
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			compatible = "pciclass,0604";
+			bus-range = <0x00 0xff>;
+			ranges;
+			reg = <0x020800 0x00 0x00 0x00 0x00>;
+
+			port {
+				pcie_ep: endpoint {
+					remote-endpoint = <&lga_pcie_ep>;
+				};
+			};
+		};
+
 		pcie@2,0 {
 			#address-cells = <3>;
 			#size-cells = <2>;
@@ -694,6 +744,12 @@ max98091_default: max98091-default-state {
 		bias-pull-up;
 	};
 
+	nfa725b_default_state: nfa725b-default-state {
+		pins = "gpio55", "gpio56";
+		function = "gpio";
+		bias-disable;
+	};
+
 	pcie1_default_state: pcie1-default-state {
 		wake-pins {
 			pins = "gpio21";
@@ -745,10 +801,10 @@ &uart7 {
 &uart10 {
 	status = "okay";
 
-	bluetooth: bluetooth {
-		compatible = "qcom,qca2066-bt";
-		enable-gpios = <&tlmm 55 GPIO_ACTIVE_HIGH>;
-		clocks = <&sleep_clk>;
+	port {
+		uart10_ep: endpoint {
+			remote-endpoint = <&lga_uart_ep>;
+		};
 	};
 };
 
diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 58035d886bf6..ed6d4b7f49b9 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -383,6 +383,23 @@ &uart0 {
 	status = "okay";
 };
 
+&uart2 {
+	assigned-clocks = <&syscon_apbc CLK_UART2>,
+			  <&syscon_mpmu CLK_SLOW_UART2>;
+	assigned-clock-parents = <&syscon_mpmu CLK_SLOW_UART2>;
+	assigned-clock-rates = <0>, <48000000>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2_0_cfg>, <&uart2_0_cts_rts_cfg>;
+	uart-has-rtscts;
+	status = "okay";
+
+	bluetooth {
+		compatible = "realtek,rtl8852bs-bt", "realtek,rtl8822cs-bt";
+		enable-gpios = <&gpio K1_GPIO(63) GPIO_ACTIVE_HIGH>;
+		device-wake-gpios = <&gpio K1_GPIO(64) GPIO_ACTIVE_HIGH>;
+	};
+};
+
 &usbphy2 {
 	status = "okay";
 };
diff --git a/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts b/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
index e16484a47653..0c2581897a0b 100644
--- a/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
+++ b/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
@@ -76,6 +76,22 @@ led-5 {
 		};
 	};
 
+	reg_dvdd18_ap: regulator-dvdd18-ap {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-name = "dvdd18_ap";
+	};
+
+	reg_vdd_3v3: regulator-vdd-3v3 {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-name = "vdd_3v3";
+	};
+
 	hdmi-connector {
 		compatible = "hdmi-connector";
 		type = "d";
@@ -152,6 +168,28 @@ led-pins {
 };
 
 &padctrl0_apsys {
+	bluetooth_pins: bluetooth-0 {
+		in-pins {
+			bias-disable;
+			drive-strength = <1>;
+			function = "gpio";
+			input-enable;
+			input-schmitt-enable;
+			pins = "GPIO2_30";
+			slew-rate = <0>;
+		};
+
+		out-pins {
+			bias-disable;
+			drive-strength = <3>;
+			input-disable;
+			input-schmitt-disable;
+			pins = "SDIO1_DETN",	/* GPIO2_29 */
+			       "SDIO1_WPRTN";	/* GPIO2_28 */
+			slew-rate = <0>;
+		};
+	};
+
 	gmac0_pins: gmac0-0 {
 		tx-pins {
 			pins = "GMAC0_TX_CLK",
@@ -268,6 +306,30 @@ reg-on-pins {
 	};
 };
 
+&padctrl1_apsys {
+	uart4_pins: uart4-0 {
+		rx-pins {
+			bias-disable;
+			drive-strength = <1>;
+			function = "uart";
+			input-enable;
+			pins = "UART4_RXD", "UART4_CTSN";
+			input-schmitt-enable;
+			slew-rate = <0>;
+		};
+
+		tx-pins {
+			bias-disable;
+			drive-strength = <3>;
+			function = "uart";
+			input-disable;
+			pins = "UART4_TXD", "UART4_RTSN";
+			input-schmitt-disable;
+			slew-rate = <0>;
+		};
+	};
+};
+
 &sdio0 {
 	bus-width = <4>;
 	max-frequency = <198000000>;
@@ -314,3 +376,25 @@ &uart0 {
 	pinctrl-0 = <&uart0_pins>;
 	status = "okay";
 };
+
+&uart4 {
+	pinctrl-0 = <&uart4_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	status = "okay";
+
+	bluetooth {
+		compatible = "brcm,bcm4329-bt";
+		device-wakeup-gpios = <&gpio2 29 GPIO_ACTIVE_HIGH>;
+		interrupt-parent = <&gpio2>;
+		interrupts = <30 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "host-wakeup";
+		max-speed = <921600>;
+		pinctrl-0 = <&bluetooth_pins>;
+		pinctrl-names = "default";
+		shutdown-gpios = <&gpio2 28 GPIO_ACTIVE_HIGH>;	/* BT-REG-ON */
+		vbat-supply = <&reg_vdd_3v3>;
+		vddio-supply = <&reg_dvdd18_ap>;
+	};
+};
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..51dea11b269f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,10 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	return hci_update_discoverable_sync(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1081,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

