Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223149;
	b=RaF+40zM4+JZMCsgAXHDL+XwfYka7SvUvwc3D63/k07AZXmn4cbb9Xv6kV7aj/09Vhb9
	 8CKeL6bxBBJUvREdC3sYbLAWklMc52yHaub71E1CQhqi3lASTYzHnliV7PwWTSnRCjzLp
	 ZxbATKYPL/llmGf2nt7RgnxiLN1bSbyJqmAqpfIY2dMG+eKArvfftlL927UgW4Z+w3a6z
	 rviN6+3okTvspTziCOid9s5hyUlBHGXTjIWFabskPv2IYpSrYiVtHs/w3qk8bLZiSbm8M
	 1qqOCUniM7CPp+oeWK/vcfIUjdsjrl2Qjco9TKatCVQVep8G/zC/TGcxY/GM/wcVr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223149;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1fMSkyRTpVZHvcoGKrBb/5wodSGCkerzOwgDxeWqTjo=;
	b=LLb2jQ9+iZN7XaH8uc4eGpoQ8QSFvo+ib934LxwEr1oXoz/p+4ip9jbk58WGVLB6EaiU
	 S3qYjooybI1q9HOrGnrYYvO3WqhcOpQpIyRa6haojFcaQNq0c6GrfvcdUwvhRG8Q0EIxz
	 DsJxy6Jw2aoaU0BhadAhaBdsRDQZE57xD2eMnf+Vmi0pXew2+VV+IkKKIs/3OZ/CxHDGB
	 vOYHJFjD4UA+klrgcKqg158maWnTqJ7wgYA7KWthqWsJMY2r/bNcWoPXx+UCIlsf1/Ljo
	 EyqZlFtgwm3UopNQBc+BOZltds/UA7EA7eQwA1vYatve0QckEJsS32R0HRYzirIDheA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nJXMTEd5;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0939E606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 14:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0939E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nJXMTEd5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796223146;
	bh=EY0L8Qw5XijdeH6YZ96IpdjgiO5oUnD7wuMjJ3XLJ20=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=nJXMTEd5b6VXldjZ/BEOGH+aPghA8W2Ch52CirM2g71xwXz7LAMJxaL1oCR5Bk8hG
	 5+wVI4ZYtU/AOdYHPDf8QAroTSB8Lw38HzAiB84TpC+p4QqKCN1i88IlVTiAaucGS8
	 +xKZdhRsWLNZm1SM1uONWekUhWh1C7KIw/Y3FT6O/rtUE+RPkPZlmTf72Q/eqSsPcz
	 FncmEb2gycMk35GMoa9metUv8KP3KUvoPzy6u/u8z5x50a7qu6QvHG9Hmyt9fsTwVm
	 ELjs3G4qrfs1h+pn+Z5sTNaWggvdEO70hGnCeIeN50bwa5Brd21gPfSDEqHWroqc62
	 EEY+gJOy3uhQQ==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0CC5917E129A
	for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 15:52:26 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 5/6] monitor: Fix RFCOMM UIH frame length and credit-only handling
Date: Wed,  2 Dec 2026 15:52:18 +0100
Message-ID: <20261202145219.834372-6-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202145219.834372-1-frederic.danis@collabora.com>
References: <20261202145219.834372-1-frederic.danis@collabora.com>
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
Content-Transfer-Encoding: 8bit

rfcomm_packet() consumed the trailing 1-byte FCS via a separate
tmp_frame view over the same bytes, but never trimmed it from
l2cap_frame itself, so the FCS byte was still included in the
payload handed to uih_frame()/mcc_frame(). For OBEX traffic this
showed up as a spurious trailing byte once the OBEX decoder started
enforcing PDU lengths strictly; drop the byte from l2cap_frame->size
right after it is read.

uih_frame() also handed credit-only UIH frames (an RFCOMM credit flow
control update carrying no information payload, size 0 once the
optional credits octet is consumed) to the OBEX channel check and
decoder, which could misdecode them as a 0-length OBEX PDU. Skip
decoding entirely when no payload bytes remain.

rfcomm_packet() parsed the UIH frame's own declared hdr.length but
never bounded the payload by it, so an L2CAP PDU carrying more than
one multiplexed RFCOMM frame would feed the next frame's trailing
bytes into this frame's payload. Clamp l2cap_frame->size to
hdr.length (plus the leading credit octet, when present) instead.

Assisted-by: Claude:claude-sonnet-5
---
v2->v3: New in v3.
v4->v5:
  - Bound rfcomm_packet()'s payload by the UIH frame's own declared
    hdr.length (plus the leading credit octet, when present), instead
    of handing uih_frame()/mcc_frame() the whole remaining L2CAP PDU,
    so an L2CAP PDU carrying more than one multiplexed RFCOMM frame
    doesn't leak the next frame's bytes into this frame's payload.

 monitor/rfcomm.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/monitor/rfcomm.c b/monitor/rfcomm.c
index d830684a9..90ddc3596 100644
--- a/monitor/rfcomm.c
+++ b/monitor/rfcomm.c
@@ -404,6 +404,12 @@ static bool uih_frame(struct rfcomm_frame *rfcomm_frame, uint8_t indent)
 		print_field("%*cCredits: %d", indent, ' ', hdr->credits);
 	}
 
+	/* A credit-only UIH frame (credit-based flow control update)
+	 * carries no information payload; nothing to decode.
+	 */
+	if (!frame->size)
+		return true;
+
 	if (obex_channel(frame->index, frame->handle, channel, NULL))
 		obex_packet(frame, channel, frame->size);
 	else
@@ -434,6 +440,7 @@ void rfcomm_packet(const struct l2cap_frame *frame)
 	struct rfcomm_frame rfcomm_frame;
 	struct rfcomm_lhdr hdr;
 	const struct rfcomm_data *rfcomm_data = NULL;
+	uint32_t max_size;
 	int i;
 
 	l2cap_frame_pull(&rfcomm_frame.l2cap_frame, frame, 0);
@@ -467,9 +474,31 @@ void rfcomm_packet(const struct l2cap_frame *frame)
 	if (!l2cap_frame_get_u8(&tmp_frame, &hdr.fcs))
 		goto fail;
 
+	/* The trailing FCS byte just consumed via tmp_frame is still
+	 * included in l2cap_frame's size (tmp_frame is a separate view
+	 * over the same bytes). Drop it so the information payload
+	 * handed to uih_frame()/mcc_frame() doesn't include it.
+	 */
+	l2cap_frame->size -= 1;
+
 	/* Decoding frame type */
 	ctype = RFCOMM_GET_TYPE(hdr.control);
 
+	/* An L2CAP PDU may legally carry more than one RFCOMM frame
+	 * back-to-back; bound the information payload to this frame's
+	 * own declared length so trailing bytes belonging to the next
+	 * multiplexed frame aren't mistaken for part of it. A UIH frame
+	 * with the P/F bit set carries a leading credit octet ahead of
+	 * the information field, which isn't covered by hdr.length.
+	 */
+	if (ctype == 0xef && GET_PF(hdr.control))
+		max_size = (uint32_t) hdr.length + 1;
+	else
+		max_size = hdr.length;
+
+	if (l2cap_frame->size > max_size)
+		l2cap_frame->size = max_size;
+
 	for (i = 0; rfcomm_table[i].str; i++) {
 		if (rfcomm_table[i].frame == ctype) {
 			rfcomm_data = &rfcomm_table[i];
-- 
2.43.0

