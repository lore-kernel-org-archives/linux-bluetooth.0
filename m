Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726323;
	b=o2zQZa3JNC80XqQVG8Fu0RVUHjVM7mgeCiM1T+/yhcwcRMMbYwAVH8KLpYqxiYwaIBtY
	 y60p9balA1tgJs1XYp9oqpTvnw8NAHyEjtat2km/joePWjllOkbmenKK7ehbhRR7iGI8m
	 AU/3SI/HFwwfTEcc1ZDxsJmnV+yKSRyuuxDOxp8hNqwDmorwBBVUz/Er+kRFJGToNVTjm
	 5rEOMHAvvGR6RziTMICpm9fEdPAAkfuXeUwzR/IRwKVHkiMMc3197J/cEtlHUU4xCwN5L
	 eo+BpYX7JWcik57H8hw6YNVpkJxrbkUOl6YOgqocEB6cpn5CNxN7d9WHRrDoX4/25cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726323;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=grLd44rKISp7wRdmvNdKql6cXRAko5CfSGdrx+cDDOE=;
	b=MwotWmJqHqZHUaS8aRMDPVhEv9av9YOisztWlpwUtruAEXQmA/OkU9TG3qzHhAVQPBHV
	 tJz7Z4Ev6dP6P9QKrRZ/ISeX41HQz+uaqxvqlf2icoLbZVb3pVgLw3em2AET07T+eZ2Fl
	 FLTcJhF+1PvVb3ksBPIjSJY8ukhkHXxRMH5hdKIM5jgup9NpvZu4GzKi9L7n3UO6WB3We
	 nP1sf+X6MCWf4DNGyMbJJOw6voVq7vljoBq41zRk3IayrawXfjjY6WqslpPx9uAuH+49s
	 fWqVFewDENhqnR0Q7HsW/cUuqyFj2nvErDUi9GKfccE4DVpmAekV4lNZEun5C4UPrnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ozg6syfkunerbjvzfe6tb3nw5y.protonmail2 header.b=v5hlh6bD;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B17F606A332
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 00:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B17F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ozg6syfkunerbjvzfe6tb3nw5y.protonmail2 header.b=v5hlh6bD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ozg6syfkunerbjvzfe6tb3nw5y.protonmail2; t=1797726321;
	x=1797985521; bh=grLd44rKISp7wRdmvNdKql6cXRAko5CfSGdrx+cDDOE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=v5hlh6bDXz/4QPt+rVDMuuWXmFBd9xrsTwX/pT2W9FSEko4UN35WCARtjcB7BZRWe
	 USHec1G36yJnd5Bz4Pmy2Bp5YYKqhGJgYSURIrM+eBFSjjX8DHnjr2bMzVD0VcccjP
	 llUwQKnmBjIBZwXkXanQuzFWA0WbxW6H7HkN1wslodWsonl/LPO5n6xGkF/eJOd8bg
	 v1xHsxOQ5gZdbl4PbeFMGqe4ds4Q5QElL3Jwq5rAmQbMFH3Y8MIlBj0jvLuC+uYrVZ
	 0dbHOwH9ZWqFOddkhvPv+3J3N0kV2sYP4tq9I63EiReR6kcJRK9JNrwRHV/IB8Bt8E
	 v+D2tc1h8S3iw==
Date: Sun, 20 Dec 2026 00:25:14 +0000
To: linux-bluetooth@vger.kernel.org, artu72@gmail.com
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.von.dentz@intel.com, marcel@holtmann.org, linux-kernel@vger.kernel.org
Subject: [PATCH v6] Bluetooth: btusb: support larger LE packets on TP-Link UB500
Message-ID: <20261220002447.835582-1-cochcoder@proton.me>
In-Reply-To: <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
References: <20261013032742.497402-1-cochcoder@proton.me> <20261029023235.1280321-1-cochcoder@proton.me> <20261029023235.1280321-2-cochcoder@proton.me> <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me> <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: b3f1253498963a40f6baf3fdacae601c0adb8a31
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL MTU with eight
packet credits on firmware 0xdfc6d922 and 0x09a98a6b. This fragments
167-byte HCI packets carrying ASHA audio. Both firmware versions
carried whole 167-byte packets with the larger host MTU. A direct HCI
test on 0xdfc6d922 also delivered 251-byte packets intact, with one
packet outstanding at a time.

For those firmware versions, set the host LE ACL MTU to 251 after
initialization when the controller reports 27 bytes, eight LE packet
credits and a maximum LE TX data length of 251. Check the available
credits as well. Leave other firmware versions and buffer reports alone.

Keep the reported packet count, available credits and BR/EDR
accounting unchanged. This is an HCI packet sizing workaround.

AI assistance: gpt-6.2-sol

Codex helped review the firmware comparison, revise the USB and
firmware matching, check the source and prepare the retest.

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
Changes in v6:
- Restrict the override to the two observed firmware versions.
- Preserve the reported LE credits and leave other reports alone.
- Clarify that the 251-byte HCI test and the Link Layer length report
  are separate observations.

With two N8s, both firmware versions stayed silent at MTU 27. At MTU
251, 0xdfc6d922 and 0x09a98a6b were clear through the clip with two ASHA
sequence discontinuities. Observed HCI completions accounted for all
outgoing packets on the older firmware. Peak outstanding depth reached
eight on that run.

Andrea, can you retest on the N7 audio and lmk if it still sounds metalic?
Also, I'm still unsure but I think that 0xdfc6d922 struggles with getting
onto 2M rather than 1M unlike 0x09a98a6b for some reason.

Previous revision:
https://lore.kernel.org/linux-bluetooth/5a7311d6f4cc94931fd753e5fe0d54a2a65=
f631a.1793315289.git.cochcoder@proton.me/

 drivers/bluetooth/btusb_main.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.=
c
index 3da2402..6e32e25 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2994,6 +2994,22 @@ static int btusb_setup_realtek(struct hci_dev *hdev)
 =09return ret;
 }
=20
+static int btusb_ub500_post_init(struct hci_dev *hdev)
+{
+=09/* Match the HCI revision and LMP subversion after firmware download. *=
/
+=09if (!((hdev->hci_rev =3D=3D 0xdfc6 && hdev->lmp_subver =3D=3D 0xd922) |=
|
+=09      (hdev->hci_rev =3D=3D 0x09a9 && hdev->lmp_subver =3D=3D 0x8a6b)))
+=09=09return 0;
+
+=09if (hdev->le_mtu !=3D 27 || hdev->le_pkts !=3D 8 || hdev->le_cnt !=3D 8=
 ||
+=09    hdev->le_max_tx_len !=3D 251)
+=09=09return 0;
+
+=09hdev->le_mtu =3D 251;
+=09bt_dev_info(hdev, "LE ACL MTU 27 -> 251; LE packets 8 unchanged");
+=09return 0;
+}
+
 static int btusb_recv_event_realtek(struct hci_dev *hdev, struct sk_buff *=
skb)
 {
 =09if (skb->len >=3D HCI_EVENT_HDR_SIZE + 1 &&
@@ -4747,6 +4763,9 @@ static int btusb_probe(struct usb_interface *intf,
 =09    (id->driver_info & BTUSB_REALTEK)) {
 =09=09btrtl_set_driver_name(hdev, btusb_driver.name);
 =09=09hdev->setup =3D btusb_setup_realtek;
+=09=09if (data->udev->descriptor.idVendor =3D=3D cpu_to_le16(0x2357) &&
+=09=09    data->udev->descriptor.idProduct =3D=3D cpu_to_le16(0x0604))
+=09=09=09hdev->post_init =3D btusb_ub500_post_init;
 =09=09hdev->shutdown =3D btrtl_shutdown_realtek;
 =09=09hdev->reset =3D btusb_rtl_reset;
 =09=09hdev->hw_error =3D btusb_rtl_hw_error;

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
--=20
2.56.1


