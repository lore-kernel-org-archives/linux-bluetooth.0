Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269595;
	b=hENjD3I2j7abtWAr9Ro6ClJDnjxPIJWawcYqr4eBen+hoQ7rukrCoWcJOy6QD5MFpJNK
	 5hWcjlKQPzCsycnzPVAjSTHQ/Tatd/nOOmomRuN3L1K13+IqHujSqWERHLgmD2aV3sd6g
	 UDHCIkhjv5m7cmY35qHvhKY6N1Nc10EIyj1uLADzDrvo/ms2ZY+4cBAcIMAQQdNMIQgFc
	 ni6H5EdNGubIXKwLBr9x+sPNdeBvfdjwloPIFw07YLHDBcw9uUuWBjk1CkqQSXY+D7NhL
	 ztZkjJ5MfWvWsOINZ58ua/ULFNm7g9en9gnJhkcIB8wGASmnXtHTrOZxGKW5z+/9VpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
	b=5kC5qTN/Zt+7FPAt5/IJPYkBKjqmrorwwWkHxoDAM6pTaF5Pz7OzNuDd0ly1qfRyf1Ot
	 GVxjPNa9Ms64DrTftUMJ4luJblj1/I56UlskHfvsyrTZtD4SUPR5Ci+GZxvwzLxPZSU0+
	 EZsQIIk/NMrlqQS14TziIUf+ZGbdepTcjuTzRB0ELFXfVyaCc3lfDYqFSruOceOqhCP0h
	 0173YWSJd/QehrVIHAfbpRkGqk/q1u3gS9FOt4PRV+YkgGxTtcdQNhBVQrG3mY52rLEd9
	 KEDK8G9tDfjjGafC6ahXDLr9v72ZKEqzJ30FOGgxoH0qWA630I0YrdKNas4BdiTuAIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VuxysWK/";
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD66606A68A
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD66606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuxysWK/
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99075306daaso2052958241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269592; x=1797874392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=VuxysWK/BQE8EnISHrpfeT2wvpQhXg0dAJpO86jL+Kxyahkvo2XLXQ36/sreTABzVM
         SFg1nCYn5YseqVcjmAoFkfywiuestXb2OkyGreut8glDaHnt6K1ft1up+UTZ5ODzH/yM
         IF9Fmau4jCe0toSYGdPf33R0oULe7jOgVJXFnxTgu5s+dC6hH+HuUjjYGQhpOsbKwbej
         9vLzuprBzdAcnDBpzwqmm9f72wvwp3Jw+ppCVsfORcdRD7pwLOlFNnCbTbrn8RmXBE8r
         uJeDNyAByzQXtwBc76NFPALmipcwPMAk7O290L7hBWCKYHdWdeu/lIP5ZBoHHz9SVmzp
         7/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269592; x=1797874392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=M8LaBUR8KFBQKlf3dLbPwLHFox9HoKw5ND9EDoYJOKQTh/QYGlkFW8gnhKXAZv/whR
         Cgr/pwLs310VRxbffhdEw978HkGmDOM5eYm5YRfmy9Dszi/LwfRFSJfJJQ3IjnErhdFw
         3cH1XPXr0XV8Td6mPmYidCLDYnCirQJBVEdREmoLwc7+NlBLajKQyri0XWIkAeL4agfz
         BelkE75tT9PeLhMw9yKdex7cbGY02aQBdD51sBdGmTBt959RDUnTk7syNifX41U8Vvtx
         gdOIqSN2D4HRp3chz4U8B+Ew3ttNeeP+Cs/b6182jC88YP7xTDO8ZvRhFc+OZCXUd5xs
         yCYQ==
X-Gm-Message-State: AB4q+uFf8jAexJfhlI0/dywizdVUSdVvfDgl1z+3iMROY0xlHrP/alwj
	/c9mn7Kq/gWz93ejyO4/fa6TEpb+jrz7G5mCecnboUVLZt+rZJK2CVYFsGtJ+/pQ
X-Gm-Gg: AZFdTZdDHIH6foYFFJXBu0ByRNwUu+38bss8Z/ZhZuZ6PumI6w68c3tGsIXGurECyhS
	bjnDZNvN9Ypk1QSgfgPzvmIYkIgWNTi9FFZaMFu6Xayu1ODiePCuP4c8ovlMWlTpsXabxbBx8ZH
	OtmBBS+W8A5ujVxbQjqMvuZp7QX90UZ455RL7KlHPMg/4Qp/HekEU7cdL5u9AlMLZFFcjQPfRN4
	nT9d7GFrsmKOFWCTHmDJfgxzVBC017k3LcvL1LstfUujZgpMnqbVOv+QZ4T9g/AfodX2u+F89HT
	zqgx1WsN8m+C6XKC9ZxHtLQhiNo6SOAZ8pr8JFJkRVNqKAuedJ93RU/AM2GsgupnvAUfAAkx8To
	sIagHFuIyXFie3tT3fkQ8ZrZ7LT5Y5Vo/zFWp716IvftgbUCe0x8Vup1sENX/ZuEmIlVb6Caiqq
	AeraowzPOu94Xl0gdaEDpx9M8oG38kbRQgYIi3XRFageOWHBkKPaOflBGs9cRHFryRQi9jDIiyk
	/XI67SvdLCctcFjU01r0XiFQoBySsTHsnkVQnFknTv9A6jspqvsvSs5aRAzj1ur7a15ZhnTPFbO
	ePGILLFzOqMy21w9jj3OBJPPTeBVCDyasXqOj41/JUoh83K8OJ0kpRXAGDymOTfg2U1cC2oRbN1
	AHYe1ilXDAKEP3iEkd3JDWuE0nIFp6OTH8Klj7F+kSAvomqRT2Bxz8DmS
X-Received: by 2002:a05:6102:4189:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7db8e1a210bmr3623924137.15.1797269591808;
        Mon, 14 Dec 2026 09:33:11 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:11 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 08/39] gobex: Fix crash when the transport cannot take more data
Date: Mon, 14 Dec 2026 12:32:23 -0500
Message-ID: <20261214173255.1070867-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

When the socket buffer is full, g_io_channel_write_chars returns
G_IO_STATUS_AGAIN without setting an error, which write_stream treated
as a failure. write_data then called the response callback of the
pending request with neither an error nor a response, crashing
transfer_response, e.g. when pushing a large file over OPP:

  g_obex_packet_get_operation (pkt=0x0) at gobex/gobex-packet.c:77
  transfer_response (rsp=0x0) at gobex/gobex-transfer.c:199
  write_data at gobex/gobex.c:501

Keep the remaining data queued until the channel is writable again
instead, set an error for a short write of a packet based transport,
and clear the pending request before freeing it on failure.

Fixes: 7e7d826aa1db ("gobex: Print error if data cannot be written")
Assisted-by: OpenCode:claude-opus-5.5
---
 gobex/gobex.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/gobex/gobex.c b/gobex/gobex.c
index 10a438391eae..f0ad5ea32c32 100644
--- a/gobex/gobex.c
+++ b/gobex/gobex.c
@@ -263,7 +263,7 @@ static gboolean write_stream(GObex *obex, GError **err)
 	buf = (char *) &obex->tx_buf[obex->tx_sent];
 	status = g_io_channel_write_chars(obex->io, buf, obex->tx_data,
 							&bytes_written, err);
-	if (status != G_IO_STATUS_NORMAL)
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
 		return FALSE;
 
 	g_obex_dump(G_OBEX_DEBUG_DATA, "<", buf, bytes_written);
@@ -283,11 +283,18 @@ static gboolean write_packet(GObex *obex, GError **err)
 	buf = (char *) &obex->tx_buf[obex->tx_sent];
 	status = g_io_channel_write_chars(obex->io, buf, obex->tx_data,
 							&bytes_written, err);
-	if (status != G_IO_STATUS_NORMAL)
+	if (status == G_IO_STATUS_AGAIN && !bytes_written)
+		return TRUE;
+
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
 		return FALSE;
 
-	if (bytes_written != obex->tx_data)
+	if (bytes_written != obex->tx_data) {
+		g_set_error(err, G_OBEX_ERROR, G_OBEX_ERROR_FAILED,
+					"Short write: %zu of %zu bytes",
+					bytes_written, obex->tx_data);
 		return FALSE;
+	}
 
 	g_obex_dump(G_OBEX_DEBUG_DATA, "<", buf, bytes_written);
 
@@ -497,6 +504,9 @@ encode:
 		g_obex_debug(G_OBEX_DEBUG_ERROR, "%s", err->message);
 
 		if (p) {
+			if (obex->pending_req == p)
+				obex->pending_req = NULL;
+
 			if (p->rsp_func)
 				p->rsp_func(obex, err, NULL, p->rsp_data);
 
-- 
2.56.1

