Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628997;
	b=pUPSSgXGBr/PdcP/nOpX8CKHW2C0VMFiO0zkYjL3AWLqAkthDbV5oz4+MDHMUoWoskMS
	 SxBD7ifTw9J/6RibQfx4pOyM/cN6/GQ1GhKfhkuk90sg92i32mdKcWKvNa9bcSdsdExaz
	 msDqGNXXrtCUuXrjpKblEprb6BJkbpJ9YQ/9M6Ti3GXO23FO4hOyI5j/MjsbyFL4UDlFp
	 qxmfEFyNCL5n1BvYNgiB0TkAG2Pb9bM1xk3GsWGqunK4I5Dz3MMm4VVDuS6PJ10AI6wvU
	 FGn8HJod6mmOOZn8dkqgmzELoW/EHI5QNDbdpa4oT828cbmH5TXmvQGapiNhyFnxOHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628997;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=oSXikyDhP/D8WS2e2iQuHg4+t9cBxSvvkZKnNUQWFgo=;
	b=XqTTZGqBEdUp/hNvfyhP7lcECT1YFoir/rSbPsv8bekHrp7A2p5cN3aFFEdfMvlDMIoD
	 HOScat3exyIGr5weBNn6BBdwSidbnz67nagUgiK/bQ+yPm0jjB+2xJbMsfaXen+ut1/ky
	 +cWLxfvPy9H3KzdTg0c8Zxp7IkC+eOTrcbFlJ/ux4/n/ZOB+Jwmxfa02iF1nXx/c5eh9k
	 jzICY7xaRzNs7VkZpM1mhfLeVLh/V0sL7JUy5TqqoEno0uS3va5T3wSJ1Y7CjETntYUti
	 gWFOQJVWmKBviwXMwIuUOJf1yhSbAx79o49vA7yq7243HGdVb9Vv7BpdxsKK6xSsA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sadiqpk.org;
	spf=pass smtp.mailfrom=sadiqpk.org;
	dkim=pass header.d=sadiqpk.org header.i=@sadiqpk.org header.a=rsa-sha256 header.s=MBO0001 header.b="L/PkEP27";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1F4606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 07:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sadiqpk.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sadiqpk.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sadiqpk.org header.i=@sadiqpk.org header.a=rsa-sha256 header.s=MBO0001 header.b=L/PkEP27
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jjYnb4PHjzMm0l;
	Mon, 07 Dec 2026 08:36:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sadiqpk.org; s=MBO0001;
	t=1796628995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oSXikyDhP/D8WS2e2iQuHg4+t9cBxSvvkZKnNUQWFgo=;
	b=L/PkEP27RrKaqivnF+IcEQs7EF4iQ03g3O0rBelapmtGtsAh1s4rXXc/sAfhrM+ged/Lj5
	gBxTaJuCynhAsIzUuW7xO7MgcVCEiiHw4K3p0uUTlfsMzlmrBPP/PvRG/2eh2Tdt+WY/Q+
	YCpNZe9Nazz5hRTj8bUI8fuXDGKisysj0vHhezrU+HUhOyOT+yQhryx6N77egPoyre6n/e
	RzzECdQlkIdH3M1ajxsUAUFhvqwu0Fo6nn48tcBjguMduHApig33X82b7pB+/UH2Cw036S
	jiF4SM3js66oMrGPiAl6AC2/EEMiq8R1CM8nTO8xIvjNgvKc0vQK8fpQMJdG+w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of sadiq@sadiqpk.org designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=sadiq@sadiqpk.org
From: Mohammed Sadiq <sadiq@sadiqpk.org>
To: linux-bluetooth@vger.kernel.org
Cc: Mohammed Sadiq <sadiq@sadiqpk.org>
Subject: [PATCH BlueZ 2/2] obexd/map: Handle "IM" filter type
Date: Mon,  7 Dec 2026 13:05:41 +0530
Message-ID: <20261207073541.602504-3-sadiq@sadiqpk.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207073541.602504-1-sadiq@sadiqpk.org>
References: <20261207073541.602504-1-sadiq@sadiqpk.org>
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
X-Rspamd-Queue-Id: 4jjYnb4PHjzMm0l

"IM" filter seems to be present in MAP since 1.3.1.  See
FilterMessageType in "6.3.1 Application Parameters Header" in Message
Access Profile documentation
---
 obexd/client/map.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/obexd/client/map.c b/obexd/client/map.c
index 1c9d7f719..d434d53b1 100644
--- a/obexd/client/map.c
+++ b/obexd/client/map.c
@@ -945,6 +945,8 @@ static void parse_type(struct map_msg *msg, const char *value)
 		type = "email";
 	else if (strcasecmp(value, "MMS") == 0)
 		type = "mms";
+	else if (strcasecmp(value, "IM") == 0)
+		type = "im";
 
 	if (g_strcmp0(msg->type, type) == 0)
 		return;
@@ -1534,6 +1536,8 @@ static GObexApparam *parse_filter_type(GObexApparam *apparam,
 			types |= 0x04; /* email */
 		else if (!g_ascii_strcasecmp(string, "mms"))
 			types |= 0x08; /* mms */
+		else if (!g_ascii_strcasecmp(string, "im"))
+			types |= 0x10; /* im */
 
 		dbus_message_iter_next(&array);
 	}
-- 
2.47.3

