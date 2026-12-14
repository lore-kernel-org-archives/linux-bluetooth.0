Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272974;
	b=c4vWIVl85Twknoj7W5hDDMg5e+2+/CFVExZngOf/EQZJSzZXSl+M24m3J+8gRanJTooZ
	 VJ67mYEyNpFCfQ8V9idMd2J9+v2oRKlglqiUQbRBN9fy0TdJvfetR97sLqXpf05g2Jb3U
	 CvyJK+SF/vOklPyBGkt3aBFGzAk9M9GBQ4I3eU2YJtNjHwZaDz7ueJwGepE5UGgAGmG4f
	 bfNVyatmrghXaI/g8DHKAR67/cIAtN9JR0Xrcr9ncOYvMgfdwy6GC2r5UYxR4UJJu72Fk
	 +J1TnbBZA7MrDNlUkhQ2BiM+I0/xcIXBQHdtbzfq7QUrGjK218ej+GpqGUj8Pyz0cpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
	b=CTU/zBGem/1n22PHSMiyUthqy5XhzSD5cYPYtETCDSKAbCMM4wB7OhWiSSH6TurEe3bT
	 4IkInz6MOWOafU63deA11jvtG2djyRLLOH/I4KJswjn++/PU0+nxwmU4dHlqgQQ1rLFTY
	 MIX7xG7KOnRenW/JM/uQ1Ls9dA39oElg6Q603TORNMVwDTC0wA5nw6qh+blqDaK3mXUK4
	 y/aNTHBgS0uxzgkDdOwA7FtO/h/iirC2Ymhlp5OjQ3OYtoCP7ujRBfZWOmIcel0vUpqv7
	 AQawPVdYAG2jEO0FlDa5S/jAZZfPwYFQ/vtpOM6wTFx3uSp3zBIHhq8WsT4DV81Lt0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DazboR6E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632FD606A69E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632FD606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DazboR6E
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9905d61449cso900340241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272973; cv=none;
        d=google.com; s=arc-20260327;
        b=VZdOqzz4E8R1diJ0YG0MeG1/GGSnfjuS1OlQAkHb5nzsEpT+F6kOQYvYnKUXVHaFdZ
         YxNiESdimVp+jVXrBv7hqZ0tgKu/4ExEcxjSn0y6B4AghVAHSO3gLvLt4V7b6eq0hoJN
         ANk5YQv0YaBAyExlgZyhvfFN1oGkp9M7xYGRl7s80SHPI4PuL7XxlNw5A6lfjlm5Sn8c
         TdyX1dm+af2xpXvWfNc/ivVdU3p2Fuvwyqz4wKsskv5+TeQ6t/pbzEVHC6aiUbIStHiB
         +oD3mKvGiasgOQozuH40/JIKcH9tUK/nNsZ/Ch+wJdAaPqTWyz532a/hdLxmAN9JZg7Y
         F4AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
        fh=oc9LUtNdsi2B9HNQBJyYuZvhmx8hhhZrum0tfxRr8aw=;
        b=sZV6UmcS2vXhID+Dp17peRFwkD6sZ977UZD6WAKY7rsESEmTK14SA8y/U90WTsokYK
         n52Ulrea0cdd6sDgTuw0XMnX6y1YH2V7C6lfFV3ZfhWIRB+2IpFOEZ+BIhu39wwExsNB
         fes1l6j0nqRmHN+9oJSQ5JjrKNWVA1KAMbOwJ9mW2fEI5CjkOBIijpnGI0ThgTHtefAl
         wySUshPK1E8w7Ch7wp9pMWyOhtLxUDQvhQ9ex3eDYVwHil5yHBuoOQu4269Y6nsMjy/y
         zMK+fBzcpiWhrK5U1vEVcQGeIcxjJNJzIB/9olyJX6IIMYCxIQL1PWy5AWi3SwqFrodU
         YLxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272973; x=1797877773; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
        b=DazboR6ER/H/Ep7mheEqwUvFdNtvo6xe/IIN/klmtVoLXylTeGnKc5AUT0mCbg0rlG
         1zy8gT2fTEDiEwiKBXOKue+nER0Go5F+fFdn41ak17JxxC1ExHihZv9AZdqCF0vEMs0A
         79w1x7UwBS/wIMMqV9+2MlTTFa9wkKPYwYOO/K/A1amgHICPV08t085BY39opHQgwNX4
         PJ7T/sfhnQwGXf2+KcEg1MlOksD+PCO0ZrQBuHzQie9TZHXD+6SSftn16tYROuKpBLdF
         wt8wfFgEuCAsayNQInRYrkwe/e3ZSChWxqL4FYAer3eKKBFkkswcwJAiaKpAvAcVVOqU
         EiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272973; x=1797877773;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
        b=fKA8V06Ap3y4W27hMQhTTWB6TFoLk5ug4fROI2ZHneW1oBCiu/u/24z9F1uX7yMaDq
         +rLNEDC65P4CyypXTgt3lYBU9BZqO6QILi8i9MrhEoBSRqBQw1ZGa5vY7dFngjLEaUDu
         bBZhNXZ15RoYwg147LoxM9R0Vy/MnhqvRCJaI/4gKEeUIPRtknEnCy7QlVTumrjKb0q3
         VUyN/lr0QTTPvbuO6yqz1te/TMh/DsFjDwbN8/83rC+NvHqbPZrvhfoYpCnNAsqCX7cj
         gtJDa/oh2GxvD2pkGzQHWTdRVJTG6Ydwhy6h+yaDB0jiyS1uL2F+YNBQXIZ6dOrUXWdt
         XKDg==
X-Gm-Message-State: AB4q+uGUwih2bVBUBUBID4lnhefTPqyCdOC0Tj9/4cKaZvsRck1BBBOO
	fgnnU8dqXEbZNphldu3SJG2R6MiMwmZUYiSF1fDkUoA6lmX378m0KSIqeNydLK58EwMFiKSNy2V
	66qJQfWrjLkFGuDQ8nuFrSww75KqH/HmdJg==
X-Gm-Gg: AZFdTZfgU0fWEDmcoW7qSuQjBiHuappxhXWfWuL0vnGtsDVCN6YGUVYadO8KaGUh/Q+
	d/PzVPiFE7ZnfOSycnA+F00H0taEDKG1/KAdaOr/TTDYeksFyTVMjLDc47qz5Gbz+HPXheyUlOY
	nbgofMdmo/kEzF7xNaDyKE585H3SVMPXhLboptRkVMSct23xJN63sgJVfsN5fI0Nbj1+iURTEyV
	t5EATT66G75LKrQMr8U1PPwCreRv7ZdBPtNg7aLv72oclQK02joR9kLFxKdjuabyj0DihwoWOgW
	bL7e9+zmJnPYlnV4FAbhirA3u9XIUvZqBgkBoQeodmVOQP8q3ljZTWZPTx6wxTI5KSvZHgEfVZ0
	+S8Nc+t27vPzMmfSOp9e7HoCgWy/CAcKj0SIqSk1MrRskAny7/tCs0+gtQwIGe83/MQlwX/0seD
	X/pm4bPA3GVx67iq1TN9ZqHnjCgYbcQKlD7oVkkKvOPfmEgm5+KvF6goRsZamnXBRJbUmJUyfoT
	FvvSu2qTQ3t0ZyvUX6FDuU=
X-Received: by 2002:a05:6102:e0e:b0:7d2:cc5a:f0bd with SMTP id
 ada2fe7eead31-7db88cf569dmr3850122137.19.1797272973395; Mon, 14 Dec 2026
 10:29:33 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:29:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 13:28:44 -0500
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David <volcmen@gmail.com>
Date: Mon, 14 Dec 2026 10:29:31 -0800
X-Gm-Features: Aa3M54qUUTY_zD8vc2zfkRCUFXrp0X_kvkQHzE26Jy9zc97KC11E7CNqKVIZYVQ
Message-ID: <CAP_gZfJK_LxZ3me4PvsBUgZwXsr8jpCL+-sqV9dTogDj8u9ykA@mail.gmail.com>
Subject: [PATCH v2] Bluetooth: btintel: Avoid completing an exception dump
 without payload
To: linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: volcmen <volcmen@gmail.com>

btintel_diagnostics() starts a devcoredump before cloning the exception
event. If skb_clone() fails, hci_devcd_append() returns -ENOMEM. The
driver ignores that error and still calls hci_devcd_complete(). If the
completion allocation succeeds, the dump worker can mark a header-only
dump as complete.

Clone the event before starting a dump. Free the clone if initialization
fails. Once passed to hci_devcd_append(), the clone belongs to the dump
API even on failure. Request an abort if append or completion fails.
The abort is best effort since it can also fail under memory pressure.
Keep forwarding the original event to the Bluetooth stack.

Tested the driver functions in a guest with a synthetic Intel exception
event and the HCI queue workers paused. With clone failure injected,
the original driver queued INIT and COMPLETE without a payload. The
patched driver queued neither. Both forwarded the original event.
The success case queued INIT, payload and COMPLETE in both versions.

OpenAI Codex assisted with the analysis, implementation, guest test
and commit message.

Fixes: d5359a7f583a ("Bluetooth: btintel: Direct exception event to
bluetooth stack")
Signed-off-by: volcmen <volcmen@gmail.com>
---
v2: Resend with intact tabs and line breaks after the mail client
wrapped the v1 diff. No change to the intended code.

Based on bluetooth.git b8897792d795. Built the original and modified
btintel modules against Arch Linux 7.3.7-zen1-1-zen headers. The guest
ran the same Zen kernel with its packaged Bluetooth core. A test module
compiled the relevant functions from both revisions, injected failures
at call sites and checked the real dump and receive queues. Initialization,
append and completion failure cases were also checked. The test stops
before dump processing. No physical controller fault was induced.

This came out of a separate investigation of AX210 disconnects.
There is no evidence that this error caused the disconnects.

 drivers/bluetooth/btintel.c | 39 +++++++++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 4cc5273..e43ce57 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4162,9 +4162,36 @@ int btintel_configure_setup(struct hci_dev
*hdev, const char *driver_name)
 }
 EXPORT_SYMBOL_GPL(btintel_configure_setup);

+static int btintel_dump_exception(struct hci_dev *hdev, struct sk_buff *skb)
+{
+	struct sk_buff *clone;
+	int err;
+
+	/* Do not start a dump unless the exception payload is available. */
+	clone = skb_clone(skb, GFP_ATOMIC);
+	if (!clone)
+		return -ENOMEM;
+
+	err = hci_devcd_init(hdev, skb->len);
+	if (err) {
+		kfree_skb(clone);
+		return err;
+	}
+
+	/* hci_devcd_append() consumes the clone even on failure. */
+	err = hci_devcd_append(hdev, clone);
+	if (!err)
+		err = hci_devcd_complete(hdev);
+	if (err)
+		hci_devcd_abort(hdev);
+
+	return err;
+}
+
 static int btintel_diagnostics(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct intel_tlv *tlv = (void *)&skb->data[5];
+	int err;

 	if (skb->len < 5 + sizeof(*tlv) + sizeof(tlv->val[0]))
 		goto recv_frame;
@@ -4178,14 +4205,10 @@ static int btintel_diagnostics(struct hci_dev
*hdev, struct sk_buff *skb)
 	case INTEL_TLV_FATAL_EXCEPTION:
 	case INTEL_TLV_DEBUG_EXCEPTION:
 	case INTEL_TLV_TEST_EXCEPTION:
-		/* Generate devcoredump from exception */
-		if (!hci_devcd_init(hdev, skb->len)) {
-			hci_devcd_append(hdev, skb_clone(skb, GFP_ATOMIC));
-			hci_devcd_complete(hdev);
-		} else {
-			bt_dev_err(hdev, "Failed to generate devcoredump");
-		}
-	break;
+		err = btintel_dump_exception(hdev, skb);
+		if (err)
+			bt_dev_err_ratelimited(hdev, "Intel exception dump failed (%d)", err);
+		break;
 	default:
 		bt_dev_err(hdev, "Invalid exception type %02X", tlv->val[0]);
 	}
