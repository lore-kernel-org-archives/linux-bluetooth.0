Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797118849;
	b=0QU741GLTlTBzMKYDQKTfeyRDVtOJxetppBRnHp6XKMGcdzzaQWhes5zik4ytyzjVlsp
	 htj0eimx6AxuM4PzzmGAQQ0ugpyUyLKrMPwpG+kIcghzgfjBdlbPiQrdU+Csvv1PMdYR+
	 z+it1p06Z4BOXPqc8mSnM7cH/l5j1YnsqpRKdioNtQ316ZJgiQ2mEMlK5MSuXzjttrrXr
	 HP0d2YR3F+t2618wmXJJJiidYEPAXWtzJW90XBRpFeqi1ZDl16HPbwDkTiws4Yc6F0vlJ
	 Qq0X3c7vVGk4Cpk3al+IhzBkYjkMPT63S9MNHmip+gSM74fgYRKSr8BA/lruipbBkRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118849;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jn1kRq/huVj9InAmqCt4zqSeccXpMFh47D5zwHkAZD0=;
	b=mbz1KjJRCIPEGdocaXyKNHWKGWiREINiaVwmrw37W9W5YbjKVUNxmNpcRAVpPeVm+e8z
	 A5Gt0JSvovOGLBClK8s7fOaHAvvp0mDxL+usl/tLUz9AGKaJsTjCJvPVWralR237xYacy
	 WUOL3fqEzKdhn7xF72W0trn0t0vgHqKUj9cRpT2HMUxFwLnVoY8h1hldF1wUKgqsl65eE
	 bws2IsRxkyge9CwPN6fNw96LFb9TU4dFlP4ZIfNcJwhIoTTTAl7c5yZWYv+y72WiMAyK3
	 9q2Dtmtf8xNRfG7It4lHK8eYZG2VzUApOjwbWQXYMByzUDsqo2+DlQKf+R7pe/8mzUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKNEu7gl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EA1606A31D;
	Sat, 12 Dec 2026 23:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKNEu7gl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797118849;
	b=YjskHARpTxXl460WAIG9JNXJRhjXcTmQv9QPFqTZ2whHIc1tcI52fpumdy99XcqlztQA
	 W95fWOyyz/XD/695T5RKZVoFNxuLMwKIngSSHK7zX3MpuKKTGX+8kHHABsfH2e/1r9HCe
	 kJow1IoPi5oG5L6d3v9C+JGmBUg8QsdLP+3Er2rUxeeRk5tnrSkAgKqArwuVRRpI/3qQC
	 vo46ogjfUjsHO7IpRTX4lFvRbq1P08MLh6jNeMbvchvoSeUqh0DoRJHCw9bVLWpSrTs43
	 9OVip8FC0cCJHq+3Di0DEWlTYn6Oaasxgm4IFGGEsS8lNGaQJP/V//Bre5++5ClV4NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797118849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jn1kRq/huVj9InAmqCt4zqSeccXpMFh47D5zwHkAZD0=;
	b=3JilKsudzjW81PoVd3VnUN40m8tJqg7b+NOry1WuvxbCevze5H+qqJdpUdfxGzkbO3pg
	 5tqqBF5Wqvw5d/ubFJh0ovQHNUI7NAkrHSAH+PjGCPc+e7Na27TfjdMZgtAKhZ88B/r48
	 v/NoEiMBVRNdVeyKqw5v0gwqeOjOrbsBTRVuwSVI26VYx1s9wAJ47+Tz39Reh4rz4GXYh
	 +UMLSXAxep4031YmqpUtmCD8Hk8V4xlxDW/Sj9NBc5G+ctRojpzWF21E755xZ558Srdue
	 bqTy0Lhzr3idBlOG5CteO1UeHR2BamzZvK6zjEyId7dO4VKeiezJiXNB2BUqFrK8NWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFD371F01565;
	Sat, 12 Dec 2026 23:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118849;
	bh=Jn1kRq/huVj9InAmqCt4zqSeccXpMFh47D5zwHkAZD0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iKNEu7glPW258qruOrKn+DQXKLnj1+wkJLpUdMFbYTVlUHRKfvo6DsrwifX7245cm
	 c7D2tWQx5KNoab0H49OYcl5azsKe8JEd71ylxIcPPLAVUi8vu6GdGd/0U6jMeZdlXo
	 8SzXZ5Xr0NTVtahQVY5m6r0sPltKmU7kFS07EFKaAaWlSRjPs7OoNRB9YNdWrztDWV
	 OYvUiJ5NYGg9G3RSq3YFDdFG/RRw5cp8bpAQp9PaqIWs4gmb1qo4wEvLMzqq4fLPB0
	 KQPAQnzBH0aPybm4+3dlDMNMnSq4LMelFW7r88aNtAKTERPejejTbJ3yM4Vy6p3AA2
	 eLzVl3EoqXqWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 532A953123;
	Sat, 12 Dec 2026 23:40:48 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 00:40:31 +0100
Subject: [PATCH] Bluetooth: btusb: Rate-limit corrupted SCO packet error
 messages
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-btusb-ratelimit-corrupted-sco-v1-1-1673c6a0217b@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAwA0F8ZORtYu6HDXxEPaxo1outI2iGM/
 budHt/lrWCswgbnZgXlRUzSVOEODdBjnO6MEqvBt/7ovOsw5GIBdcz8krdkpKRa5swRjRLyKbg
 4EHXt0EM9ZuWbfH7/5fq3lfBkynsK2/YF5uuVnIEAAAA=
X-Change-ID: 20261213-btusb-ratelimit-corrupted-sco-e7b1d8cc3084
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797118847; l=1375;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=TnB8kEeMPsDrQGapDT5GFPHDVkkyA9NolPmOhl6hp2M=;
 b=PEpsPDcd4OkITWLL74ZyZkrS65xGQDnAEn5yiqBFFUnQCs6+4HUhMtebpQRKsHAFeQ21LTDeD
 FmaUlP1deZPCZ517li9TWOoD5YOhcARn2VRbFsynzAkjadmZRUjH7E3
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

USB isochronous transfers are unreliable by design, and each ISOC URB
carries up to BTUSB_MAX_ISOC_FRAMES (10) frames. When starting or
switching SCO codecs (for example mSBC to CVSD on Intel 8087:0032), the
first one or two ISOC URBs can contain unsynchronized frames, causing
btusb_isoc_complete() to flood dmesg with 10+ identical "corrupted SCO
packet" lines within 10 ms.

Use bt_dev_err_ratelimited() instead of bt_dev_err(), matching the
rate-limited SCO error logging already used in hci_scodata_packet().

Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/bluetooth/btusb_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c..0a96ce8c4 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -1843,7 +1843,8 @@ static void btusb_isoc_complete(struct urb *urb)
 
 			if (btusb_recv_isoc(data, urb->transfer_buffer + offset,
 					    length) < 0) {
-				bt_dev_err(hdev, "corrupted SCO packet");
+				bt_dev_err_ratelimited(hdev,
+						       "corrupted SCO packet");
 				hdev->stat.err_rx++;
 			}
 		}

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261213-btusb-ratelimit-corrupted-sco-e7b1d8cc3084

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


