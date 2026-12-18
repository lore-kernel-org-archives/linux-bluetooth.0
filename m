Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579323;
	b=KRzPLbcWaXeX5thsAMCFgh1HOhcGdemAjne7J3Cj3c8BFVY8kn1wxZGirEwjs5cMJbM8
	 GbuY7fLaGbIcwI6pMj9z03t2F3KDOq/pVUplkLtYQCUweXHdFN/QqqbaDi8/3KFY3l0Z6
	 dTz1Ik6mD8gKIifuXW63+HC1vna7xMdlR4w1JxEA3vsn9gSUOmMgVp580cGkR78YsdrLU
	 WekXP+NuEDuXb73i4oCMTinB3HDzDmLb7lhmL4/ZdnhSHmdHu2dTH4j86uhLL31MQtwsW
	 nQm7QIgMLraOIi35mXJsPcLN2dXhuJOTrF/onlPcHd5A3nasvDhYqOQiFY2jNivxbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7cQ9SwmUvfjURuzymIu0ywOpT+gU81y4/oFE4vR0SD8=;
	b=dg2lJdIo2uihuoMQbeFxj9wTdGt5J+Cdjt+xggVYsFpRpnYOuTEYnnQat+SIIvTR35Bq
	 htAuANd23ti3lcTbKw5cO9wRXXlJiQEYNNSWUYXPbWz3KxpoTUn8j2ErNu423Q2Uxb3EG
	 qN19GPiALyNGpzE6ZrLbDMWR6W0+Y5tWmr66FsXi+u7LjdmbgXxVMFoK6CsO4cia8K9l4
	 +9bgC85/WpNO4GwH3f17KhmaT1uzJibWLsc36Im8qorcVUhIYwobas1WqY1YKhGz6fTCI
	 cqcLiv3jFfrnL1xpyby5ejKkC+iYstFhEAJ8g5KAFJPRRmkiuMF3xDUR/hUT+h8n72Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=BhGDeeLf;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B49606A32F
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B49606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=BhGDeeLf
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso7622371fa.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579322; x=1798184122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7cQ9SwmUvfjURuzymIu0ywOpT+gU81y4/oFE4vR0SD8=;
        b=BhGDeeLf8sG/i4j8SbpVBU2dgkksQBvwp4Mb8peGI9QIvbHZwRhM8AFmkUru0O7zyV
         NBFgrtcXWiSQOxK6y6EBRIY4juUYHBv/Nv7BHbOgLc9i1FvK0LEURtp4XdkaxjuFSUwX
         FM5vcUGnmTPoHTNVwNIFK8+ltLf8Ef8dhj2yc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579322; x=1798184122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7cQ9SwmUvfjURuzymIu0ywOpT+gU81y4/oFE4vR0SD8=;
        b=ddXn5ZBYA9b3RAgJVohX8jgamw6hL9EKUistWqyl+rISfafRV2WAP26WxZb6y3DnZS
         fZuQuehYIN+F/HHmAoevlmbRVoKRQkegBOEkXsuwfR1AQh57oxgd4Oybg43xGqsIi+nz
         +ehZxxwGOsc3nou8P+vKou5OhlGBMitsvoG95XKdHl+jE7z1PkuXhi78LAusXtULetap
         467NVpGcg8uzTJGLz7GKqH9GT0cQN6PcVKd55JnjnMqlRjpb9o+/+QXlXO1+2G4dKIuA
         2SCvJ361xANuAGI4VqOJd/YzTylPibqHYTLdVV2wMf4DXBqDFd30i0pxZQkU77bMj4Vd
         BALg==
X-Gm-Message-State: AB4q+uFp4VTN8wXuN2Gv/3q9bqyTkydff5yRA0mZPOoM7nUxFlmasYmx
	hBG0f3BiAheYRjBhnwDpjQxcGtkBHGkQ8Zry4cNpeLqTUhdc/INRBDqaUNFSoDK0P4McLHbRLi0
	42uhpgdCl+g==
X-Gm-Gg: AZFdTZdVHNzZ8g79vcQl+WnDxHwCFJRFT/G1OCuOAsKCF1EoXIywEyhBLfeRrTvVTVN
	qE+ahrQNlLJj+j32BPmU63W+ZZpcrTglHZeaArwS9yJw90LX18POw3VQVi+fXG9lQSB56inFg9v
	LDceXXBo2m76bljxhG+Aw/3tNQDJFP1I0JQBlCY5Y8C/Zz93HXDjiu/PG97e3ojHD6zB/TXeGws
	blVDr+q+TCwm1+p5jJTVxi8kWR/Bbv8cRf0ZbnsRIp3+wJppESaA7YFck4cWEdMw0fslB3z2WLy
	4A1yOeJmYL8I40QOd9cIHlt/GkPpwupKV4P1eEoxBZc6fhyIhOu3d/+uIthM4azs0jDzMEiqEHF
	A1BPBpnGkhd7aU+UkSw1W01/Na+oVfd4w5Rw6FxB1DlLHhKWOC6f8NxuCCJh4zPvvOTzgYyO6N6
	EDNf2eyiAyBtDd7bD5SZIm5mgPhavwN0PFUgKsjuumFNGWOBOWw8gLEgvUZCmSfuCh9EwG/CQKr
	PxYIdAkHI10M3jr+gOlupqAo7CC8UDllw5eMTqx4S+fAWTwyMu4e+ycDQsredCeqcZal3VICFsS
	nXPUa0nlvgQ6bpieG7rv5aQyrCgxXgvTq8YwGp9XOLkELcgO4fL16SgbJWFcP6F4RHZOF8o8oz/
	s1QQfCDHQXpzgS1cyuN4CgPdS7KuAk80TeG901j8nCeTQ7PenpkWp2Es=
X-Received: by 2002:ac2:568b:0:b0:5c3:9ff0:cf67 with SMTP id 2adb3069b0e04-5c55af0a2f6mr1112913e87.23.1797579321767;
        Thu, 17 Dec 2026 23:35:21 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5400dea38sm2294578e87.0.2026.12.17.23.35.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:21 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/3] avrcp: Reject browsing PDUs shorter than their length says
Date: Fri, 18 Dec 2026 08:35:17 +0100
Message-ID: <20261218073519.2712548-2-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
References: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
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

handle_browsing_pdu() passed a PDU to its handler without checking that
the received operands hold the header and the param_len octets it
declares, and handlers read their parameters by param_len: a header-only
request read whatever was in the buffer after it. Such a PDU is now
answered with a General Reject (invalid parameter).

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 8e60ca670..cf67acef7 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -2152,6 +2152,16 @@ static const struct browsing_pdu_handler {
 		{ },
 };
 
+static size_t browsing_reject(uint8_t *operands, uint8_t status)
+{
+	struct avrcp_browsing_header *pdu = (void *) operands;
+
+	pdu->pdu_id = AVRCP_GENERAL_REJECT;
+	pdu->param_len = cpu_to_be16(sizeof(status));
+	memcpy(pdu->params, &status, (sizeof(status)));
+	return AVRCP_BROWSING_HEADER_LENGTH + sizeof(status);
+}
+
 size_t avrcp_browsing_general_reject(uint8_t *operands)
 {
 	struct avrcp_browsing_header *pdu = (void *) operands;
@@ -2173,6 +2183,16 @@ static size_t handle_browsing_pdu(struct avctp *conn,
 	const struct browsing_pdu_handler *handler;
 	struct avrcp_browsing_header *pdu = (void *) operands;
 
+	/* The header, and as many parameters as it says, must be there:
+	 * the handlers read what param_len promises.
+	 */
+	if (operand_count < (size_t) AVRCP_BROWSING_HEADER_LENGTH ||
+			operand_count < (size_t) AVRCP_BROWSING_HEADER_LENGTH +
+					be16_to_cpu(pdu->param_len)) {
+		DBG("AVRCP Browsing PDU too short: %zu octets", operand_count);
+		return browsing_reject(operands, AVRCP_STATUS_INVALID_PARAM);
+	}
+
 	DBG("AVRCP Browsing PDU 0x%02X, len 0x%04X", pdu->pdu_id,
 						be16_to_cpu(pdu->param_len));
 
-- 
2.53.0

