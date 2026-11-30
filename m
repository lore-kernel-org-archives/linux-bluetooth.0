Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.18.0.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052115;
	b=i8zvkObnOh8zhA8RGWkYT6FkS9Y0QVRX7zPmB7LCvrwwSfucXVXUfueuFCDIEqKpkxxa
	 0HP8X/BTsfJrNc+6UIrrPMfDITE5eJw/eGLLBXSsYFJvyBecJO2GGiuYJcjnR1tt1wb0c
	 8E5Rxjv2puNqkBW+J3EhAX4Ejq2CYa+Ol4h07HR8qAgs1kQxzsbkKUxW499RJzJbpccXg
	 fU9JHDC2hLxdpZzxN+ZGLlehDyeGnn3AB0i5hBgTqv3AwcsBcqaLSjNt8wix3pxkxku3Q
	 816lTg7OmyzjGwPts0ema92yfHHMk9/ZMF38F3Yg21JjN3gvFa7vn4MpYeUbxd/CwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Auth-Info:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IzAp3Akg+hGkapcpaqUvrcAL5X6X2Xq+R3Uq/aJpono=;
	b=fUQljqFuUTBdKLUwS0xv5M/7YdnkoHBJfxkBW4hWuJih7MOiJTnfoC+JZRTtQ/igXpmC
	 NkUDBJ0dZHo29TRb5IIWd0TIn5rnitF9v637Q06X+FbC6q/RSOeJ4wBGFeBntYc/dLrKD
	 QJpnoQyYkBz3O16kLiv7r1JnKSfM6mPacO9kcAcMYyybkJz8sV8JuXCOoan9HIOcRI9Fy
	 WvwK9KvOIw8ZX5/Dpof/yB/HWjX57QtzPgXytI+JTj/FP75LkH6Y6vLuDZST8nurOdp2C
	 Qtp1ab2vuCIacwesp3+OPytrFOzkSCSKOXHpi0tIGVCqpUw1m4XOPWobQPSh/2Bv8tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=muenchen-mail.de;
	spf=pass smtp.mailfrom=muenchen-mail.de;
	dkim=pass header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=0zu4JQ+l;
	arc=none smtp.remote-ip=212.18.0.9
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E53D606A33A;
	Mon, 30 Nov 2026 15:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E53D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=muenchen-mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=muenchen-mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=0zu4JQ+l
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRX1h4Fz1r86p;
	Mon, 30 Nov 2026 16:21:44 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=IzAp3Akg+hGkapcpaqUvrcAL5X6X2Xq+R3Uq/aJpono=;
        c=relaxed/relaxed; d=muenchen-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1796052104; v=1;
        b=0zu4JQ+l+IH5P7lZ3ci2olIg170Ui19DGGCj9tP2FXUOWp4HoKv64lcklsKgGfT3
         nGgPzCQJNZU/7DMQVJmqtjrpwGe/pwnQXpwalT5F1NnZCZ9lwYNjV3ILinsSXqmX
         /3jcatl3isw3rjARx7DerBAMHhyMr+Ls8TiDfMVVD1Ym4n1UhBBHPaOBZU85QMWS
         DvbTsQVSeA1/7QoWdByioTNZpiMy3YYi6VIG4fnFgZDk5/EFPlZhpvvpVS4Q/gkP
         Vu/BLF98qKTx7xw5JjC1b1ZujjFGX5eWD29lM24Wao4L1aPz9YpVaBmU+XnE+PyR
         2J6YN7qtO4XIcsOkodFPMQ==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRV5v11z1r86Q;
	Mon, 30 Nov 2026 16:21:42 +0100 (CET)
X-Auth-Info: D4MEIjDlkrlFSdwtY27N+kcPC2ppGrpyT0M3hRPLAR2/zRg0C2Hgmj5Akw+yA7Zo
Received: from wiesel.intern (ppp-212-114-182-19.dynamic.mnet-online.de [212.114.182.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jdSRT04v7z1qqlS;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
Received: from murmel.intern (unknown [IPv6:fdea:9b79:8984:1:bc7f:36b8:d897:ad34])
	by wiesel.intern (Postfix) with ESMTP id 80BB779A06DD;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
From: Thomas Gerner <thomas.gerner@muenchen-mail.de>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
Date: Mon, 30 Nov 2026 16:20:50 +0100
Message-ID: <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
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

The bluetooth module of the Ampak AP6203BM is identified by the btbcm
driver as BCM4362A2.

Without this patch the hci driver prints this message:

Bluetooth: hci0: unexpected cc 0x204b length: 1 < 3
Bluetooth: hci0: Opcode 0x204b failed: -38

To getbluetooth working it is necessary to disable reading of LE tx
power on the BeagleV-Ahead board similar as for several other devices.

Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
---
Changes in v3:
 - As suggested by Drew Fustini use of_machine_compatible_match() for testing

No changes in v2

 drivers/bluetooth/btbcm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/bluetooth/btbcm.c b/drivers/bluetooth/btbcm.c
index 065536d4ec76..e58a14184038 100644
--- a/drivers/bluetooth/btbcm.c
+++ b/drivers/bluetooth/btbcm.c
@@ -438,6 +438,11 @@ static const struct dmi_system_id disable_broken_read_transmit_power[] = {
 	{ }
 };
 
+static const char *const board_broken_read_transmit_power[] = {
+	"beagle,beaglev-ahead",
+	NULL
+};
+
 static int btbcm_read_info(struct hci_dev *hdev)
 {
 	struct sk_buff *skb;
@@ -469,6 +474,10 @@ static int btbcm_print_controller_features(struct hci_dev *hdev)
 	if (dmi_first_match(disable_broken_read_transmit_power))
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_READ_TRANSMIT_POWER);
 
+	/* and for boards with broken Read LE Min/Max TX Power */
+	if (of_machine_compatible_match(board_broken_read_transmit_power))
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_READ_TRANSMIT_POWER);
+
 	return 0;
 }
 
-- 
2.53.0

