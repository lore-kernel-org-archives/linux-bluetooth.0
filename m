Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154805;
	b=M8Oikup6nCX+crPFgaveMk2mf+RKDjlhwQlkL8zy8h1/pbdVbVZ/AYUcISN/h+s7xn5v
	 dO7nkG3EmTn5ooo4YObP+PdC3XtxLUvpMpEyjo7Wf58KFvL/GMO8TEhUNqotReLeNlUEO
	 UnuyFei/QYOBGJwWozToFbYsdvz6WCJZiBtdrpvIx2c1SZfyJzQpbse+rSEzWex6rMslQ
	 PFKsN0ZD6wBRunosybRtYd64oRqCfoLe59gY/ikxvyo05+KL2PCYJiujHbxtaLy8lt0BH
	 QXId8i7lgV+VfVll6Gi7ZZ7oKG+bw790mCXWuaCU+Ub4r8V+pFvnq/zkModvUlfFQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8xFZA4rbG+brXcFLXMyI49gYPQp7W7oRX8nWpt0g/Ws=;
	b=Wp/Xf40mzYEhke81ImeyD34ubfoQUktTBuja85PY1M55GWb98lvmxyaVV48+2qSl/av8
	 1WHYOVB3NqSMx24IvbvfIO3xh4Hf+/XVP6IaAl16bZX3tKBfgq+aGhkWYV5wBznYT3AOM
	 z3J7TjaAKu+ben6KGOzaVnL8KhCTFct9omRyDL3IWQ5sOQCfErZDjuseouK4k8wcTccPZ
	 qJ1llFs9Vh47D9V+paw3B1G3e2ZlkXN6igbiuBQFQaCPpXOuIdmyBhMasOFdMHubnbdWp
	 slfB1w9GKg9adD2svP9+ZP/HM0OFpIA6Dn4TUJf+eKtKMchZjABSjLoNvgd3ydba8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=baLeE0C9;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ADF606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2ADF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=baLeE0C9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso10712841f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154803; x=1796759603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xFZA4rbG+brXcFLXMyI49gYPQp7W7oRX8nWpt0g/Ws=;
        b=baLeE0C9rorN63cisjrT0uZEnCmkT1+5CexX4tEoVrZCoVVEwoHKQiFIKRCAAwogtP
         bby3GtGba3Ytz2/1/82GnAjLKrgTFYrAgaxb2Vz7fkhFNpWeGsDjfvZ2l9TmPik0wUHB
         +EhRoFZ73XRNsI2wbpnoKbPk/4Z9xb7onKY5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154803; x=1796759603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8xFZA4rbG+brXcFLXMyI49gYPQp7W7oRX8nWpt0g/Ws=;
        b=AWU9AX8ReyTiMN6Iv86g069hKiXX1w7Vp0nojWrFVBcP1plZ7uWW0r7G7SjVoG6U2v
         nqAMD113ZTta+V0GUG+ZCvqW+zLItz2F3q8Jjh6CKbnZlOqctJCL31HZZBzJlhECbCZx
         wj61ogyxRFUVq7HLI3tTRDtNN87EhyEiN4yHFz3L42gDUuVCeXcLmYK6HDJR0wHKG+Z1
         VC3H/j3gxiEq6FqdVShUQl8R9LlLuLQI8RTWq08m//sD+Z0nd8zyqNnrOs8ebUiYDxb/
         SDcEqz7IJ2U1CGy2Bp1C5KyIAkDgyiqPJ98QQTopElU9iS+RSUv1lUU2t7jcMpkz776y
         Y7wg==
X-Gm-Message-State: APuU4Z/XMBWKrTbHwK0CqVjabLTEkUlHxKOCfVNe6RH3GlplROH/9Phn
	F1mgH+F2mc0H5ymC+f/XIOMf+K9cTpsTNp3je+Gro/xMbwYKzeW67AyYL2Wk9kvIaj6CDrtRaEo
	f47gu
X-Gm-Gg: AZFdTZeAzFKpSKjhJPdAHZ9HO9xQVhlcbFpzfqR7uJYilxpKzUcsH8Rf4qv7pDYtok9
	5My9ldMqqF+d5M4zQdEKJfH1jz7bhqx17Oy7TDQatTRMGqOO3D9lBEA27n5UKctzxzzu+SnjjZ9
	iCRyP/uBXssOxx1+88s+DrS5eDyMxGwwqy2l/MoR5KHjsXsFUXpFKN1zvVUODPNirOndMhvOd/e
	/aEjIChf0lGriCQbEAI60LR1/9jexFaziSK7MyD9CliiSQoQ4eEa5VOlhCEa6iNESOL/MT6AtTB
	ClFoDgevqVZruClNETVlvRKxpZdg3TzL99d2yOmiVtEPmYl2pBw0G8jScV0xNOs6b/wemavENes
	kRxoaZGusUNVHe1mBQiMwWA2jAMfFwdI0qKicp/nxFTJmqlYbdqBZc5wRwYxy+OwU+AskZhOysL
	W+KSeTWx57WbKZ26bzoS4W4xoQZaxdNtsPVqDGFtRCoMb9d5/bQWaH4QL7jw7NpxPsE6xOn/SO7
	aQQM/w1Nu4CxUHK6sH7uCfpVThGSWzjSyY4OKFEFt/LYQFYpfVH3YSCbRTwNep80UPT3VEJlG8l
	VPHPd4y3eZGjcGkVjaXfLRKzQXUY3qlvq4m95tYU2m3jnbcROy+kcoTGyYG0klcWYA==
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr74365177f8f.2.1796154803096;
        Tue, 01 Dec 2026 11:53:23 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:22 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 8/9] shared/att: Add bt_att_shutdown
Date: Tue,  1 Dec 2026 20:53:12 +0100
Message-ID: <20261201195313.3564498-9-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

A bt_att user can't close the bearer itself and have the disconnect
handlers run. shutdown() on the fd isn't enough: the read handler then
reads end of file, takes it for a short PDU and keeps its watch, so it
runs again and again and the disconnect watch, at idle priority, never
does.

bt_att_shutdown() closes every channel the way a timeout or a protocol
error does, and the disconnect handlers run from the I/O event.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/att.c | 20 ++++++++++++++++++++
 src/shared/att.h |  1 +
 2 files changed, 21 insertions(+)

diff --git a/src/shared/att.c b/src/shared/att.c
index 45ae9698e..369666a83 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -1451,6 +1451,26 @@ int bt_att_get_fd(struct bt_att *att)
 	return chan->fd;
 }
 
+/* Close every channel, as on a timeout: the disconnect handlers then run from
+ * the I/O disconnect event.
+ */
+bool bt_att_shutdown(struct bt_att *att)
+{
+	const struct queue_entry *entry;
+
+	if (!att || queue_isempty(att->chans))
+		return false;
+
+	for (entry = queue_get_entries(att->chans); entry;
+						entry = entry->next) {
+		struct bt_att_chan *chan = entry->data;
+
+		io_shutdown(chan->io);
+	}
+
+	return true;
+}
+
 int bt_att_get_channels(struct bt_att *att)
 {
 	if (!att)
diff --git a/src/shared/att.h b/src/shared/att.h
index 4bee694e4..f2dd00ef2 100644
--- a/src/shared/att.h
+++ b/src/shared/att.h
@@ -34,6 +34,7 @@ const char *bt_att_ecode2str(uint8_t ecode);
 int bt_att_attach_fd(struct bt_att *att, int fd);
 
 int bt_att_get_channels(struct bt_att *att);
+bool bt_att_shutdown(struct bt_att *att);
 
 typedef void (*bt_att_response_func_t)(uint8_t opcode, const void *pdu,
 					uint16_t length, void *user_data);
-- 
2.43.0

