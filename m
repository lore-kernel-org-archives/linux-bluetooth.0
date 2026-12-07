Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660619;
	b=LmbJWxgHY0pNO2fvMqX9wJA94qwFC4B03uQCyBpWaCYVkNs7BS5EMZDd7oZjEFSo3D39
	 pdlKsB7hZo8Z0y/ck27TvOV40/+XU1aRDZUcMcBzVV/hV45wl5Bn6J3OCByRTKVbqIejR
	 mLDactWs7uW48jjM7CsqikkBZhHgBaTQT3odWhaWiFc8edmlke+WCqlMvAyLpciZfJSpI
	 C8L/EzsE8gHi1pCZmIEvA/sWzfYa5U/gm7FijjVm+6hvtYHLzZe5d0NDADDxnlg/UUEUJ
	 KJJuiJIxbEhryMl8JaO1qdb1sZNqR3V4H6h3FZxLg5Q0K7hPt61Z81cdCmdx93r156w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660619;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ae54sQm7qiwXfmgZZZqoD5IYMekATx4xFZSyzILHD5M=;
	b=oGD1+132QVQrIS03Ydig7FKqPAKfoC7VnjkxTESTa4DMn3ijR5PA6cbVYJZx8ut7tHb+
	 iM+SoCfSUPn3TV6m/h4oW0c0qGHxsJFz0TnMTPYtq1GHc4fDlWg0c54HDkpeKKqQIPcYK
	 aLLLoUoM40DhbCX2QiRiCCE5AZPM2z55vyu/718iZlowRUuIqAAiYmuv/39i8c81I3UTp
	 ibS+HevjEXhJrI1He76bvEJ5wNqSwHD09Sinwd/YWKrp7s3y8Pj5rTFwx/UShkV3x+8f4
	 W314URUMXoV0ZAuWujyQUJ7VezYm18D8vXSGmONUWn8rkR/FdY9wrCuJZiUxfGYGmkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LKOqvH95;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8616606A68C
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8616606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LKOqvH95
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796660616;
	bh=M8Kwd7/N9SGVAr74u0VkOh3Ssf+uFJPvRjLt5WTNEXA=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=LKOqvH95mHC9HgW5OaWh/gy9KQ7WkDXuuOW+OraRcUXS8trzmHNTMBvqyaAyi2EMC
	 irW0VAipzNVeahXZkWpjEEZ/v3rjrk7VP3x2MFYbW736a+aOd3jUj6gJi1LfiHuY1J
	 scyeZ4kQaRexxIzrj+trGpZdORguFC74A7F363XeNBymX8MFKXhAwRwEedXDVCo/T7
	 o2/3LCW65+xlDmv0cJ2dGm5BL04M6Wju43Cv+aK5OktXNBo9hb6rO93KKZ9OwAAZeX
	 dLBt1/mO0N4Ha1uOsdwft21EKkesVdLtn2LlF5rmbsDnrTayke7F0CryGWZdtW6ruV
	 0uMOXCT1XqBOQ==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2302F17E12B9
	for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 17:23:36 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 7/7] monitor: Reassemble OBEX over RFCOMM in ERTM stream order
Date: Mon,  7 Dec 2026 17:23:26 +0100
Message-ID: <20261207162326.1412997-8-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207162326.1412997-1-frederic.danis@collabora.com>
References: <20261207162326.1412997-1-frederic.danis@collabora.com>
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

Over an ERTM channel, a retransmitted SDU can be captured after later
ones, so the UIH payloads of an OBEX PDU split across SDUs were
appended out of order, leaving the decoder waiting for a bogus length.

Pass the stream position of each ERTM SDU to the upper layers, with the
first position not received yet. It moves past positions as they are
received, acknowledged by ReqSeq without being captured, or a full
sequence cycle back.

Hold the UIH data of an SDU following a position not received yet, and
append it in stream order once that position is received or known to be
lost, or once more than 64 frames are held. Frames are still decoded in
capture order, a PDU being decoded with the frame completing it, which
may be a frame of another DLCI on the same multiplexer, so each
reassembly buffer keeps the parse callback decoding its PDUs.

Assisted-by: Claude:claude-opus-5-5
---
v8->v9: New in v9.

 monitor/l2cap.c  |  42 ++++++-
 monitor/l2cap.h  |   6 +
 monitor/rfcomm.c | 294 ++++++++++++++++++++++++++++++++++++++---------
 3 files changed, 287 insertions(+), 55 deletions(-)

diff --git a/monitor/l2cap.c b/monitor/l2cap.c
index 1de0f70bb..c9e71215b 100644
--- a/monitor/l2cap.c
+++ b/monitor/l2cap.c
@@ -114,12 +114,17 @@ struct l2cap_sdu_fragment {
  * relative to the most advanced TxSeq received (high/high_pos). seen is
  * a bitmap, indexed by TxSeq, of the frames received within the last
  * seq_mod positions, used to detect retransmitted duplicates.
+ *
+ * In ERTM mode, next_pos is the first position not received yet, which
+ * lets upper layers reassembling a stream across SDUs put the SDUs back
+ * in stream order.
  */
 struct l2cap_sdu {
 	bool valid;
 	uint16_t seq_mod;
 	uint16_t high;
 	uint32_t high_pos;
+	uint32_t next_pos;
 	bool ack_valid;
 	bool ack_received;	/* ack received by the local host */
 	bool ack_inferred;	/* ack not seen, taken from the first TxSeq */
@@ -2051,6 +2056,8 @@ void l2cap_frame_init(struct l2cap_frame *frame, uint16_t index, bool in,
 	frame->mode    = get_mode(frame);
 	frame->seq_num = psm ? 1 : get_seq_num(frame);
 
+	frame->seq_valid = false;
+
 	packet_get_context(&frame->tv, &frame->num);
 
 	if (!in)
@@ -3134,6 +3141,19 @@ static uint32_t sdu_pos(const struct l2cap_sdu *sdu, uint16_t txseq,
 	return sdu->high_pos + m - behind;
 }
 
+/* Move the first position not received forward to pos if it is behind,
+ * then past the following positions already received.
+ */
+static void sdu_next_update(struct l2cap_sdu *sdu, uint32_t pos)
+{
+	if ((int32_t) (pos - sdu->next_pos) > 0)
+		sdu->next_pos = pos;
+
+	while ((int32_t) (sdu->high_pos - sdu->next_pos) >= 0 &&
+			sdu_seen(sdu, sdu->next_pos % sdu->seq_mod))
+		sdu->next_pos++;
+}
+
 /* Move the most advanced position forward. Positions entering the
  * window reuse the TxSeq of positions a full cycle back, which can no
  * longer be retransmitted, so forget them for duplicate detection.
@@ -3187,6 +3207,9 @@ static void sdu_advance(struct l2cap_sdu *sdu, uint16_t txseq, uint32_t pos)
 done:
 	sdu->high = txseq;
 	sdu->high_pos = pos;
+
+	/* A frame a full cycle back can't be retransmitted anymore */
+	sdu_next_update(sdu, pos - sdu->seq_mod + 1);
 }
 
 /* When a ReqSeq covers more frames since the previous one than were
@@ -3199,6 +3222,8 @@ done:
  * first one captured may still be unacknowledged, so a ReqSeq behind it
  * is expected and is told apart from an advance by being within half
  * the sequence space.
+ *
+ * Frames before ReqSeq which weren't captured never will be.
  */
 static void l2cap_sdu_ack(struct chan_data *chan, bool in, uint16_t reqseq)
 {
@@ -3225,9 +3250,16 @@ static void l2cap_sdu_ack(struct chan_data *chan, bool in, uint16_t reqseq)
 	acked = (reqseq - prev + m) % m;
 	sent = (sdu->high + 1 - prev + m) % m;
 
-	if (acked > sent && (!inferred || acked - sent < m / 2))
+	if (acked > sent) {
+		if (inferred && acked - sent >= m / 2)
+			return;
+
 		sdu_advance(sdu, (reqseq - 1 + m) % m,
 					sdu->high_pos + acked - sent);
+	}
+
+	sdu_next_update(sdu, sdu->high_pos + 1 -
+				(sdu->high + 1 - reqseq + m) % m);
 }
 
 /* A frame beginning an SDU (Start/Unsegmented) at pos means that an
@@ -3319,6 +3351,7 @@ static bool l2cap_sdu_reassemble(struct chan_data *chan, bool in,
 		/* Keep positions congruent to TxSeq, which indexes seen */
 		sdu->high = txseq;
 		sdu->high_pos = txseq;
+		sdu->next_pos = txseq;
 		pos = txseq;
 
 		/* Until a ReqSeq is seen, the first frame captured is the
@@ -3345,6 +3378,13 @@ static bool l2cap_sdu_reassemble(struct chan_data *chan, bool in,
 	sdu_set_seen(sdu, txseq, true);
 	sdu_drop_dead(sdu, sar, pos);
 
+	if (!streaming) {
+		sdu_next_update(sdu, sdu->next_pos);
+		frame->seq_valid = true;
+		frame->seq_pos = pos;
+		frame->seq_next = sdu->next_pos;
+	}
+
 	if (sar == L2CAP_SAR_UNSEGMENTED)
 		return true;
 
diff --git a/monitor/l2cap.h b/monitor/l2cap.h
index 18b8d2f88..af7c1ecc0 100644
--- a/monitor/l2cap.h
+++ b/monitor/l2cap.h
@@ -27,6 +27,9 @@ struct l2cap_frame {
 	uint16_t size;
 	struct timeval tv;	/* Timestamp of the carrying frame */
 	size_t num;		/* Number of the carrying frame */
+	bool seq_valid;		/* ERTM SDU, seq_pos and seq_next are set */
+	uint32_t seq_pos;	/* Stream position of the SDU */
+	uint32_t seq_next;	/* First stream position not received yet */
 };
 
 void l2cap_frame_init(struct l2cap_frame *frame, uint16_t index, bool in,
@@ -51,6 +54,9 @@ static inline void l2cap_frame_clone_size(struct l2cap_frame *frame,
 		frame->size    = size;
 		frame->tv      = source->tv;
 		frame->num     = source->num;
+		frame->seq_valid = source->seq_valid;
+		frame->seq_pos = source->seq_pos;
+		frame->seq_next = source->seq_next;
 	}
 }
 
diff --git a/monitor/rfcomm.c b/monitor/rfcomm.c
index 40176bebe..5ec24b40e 100644
--- a/monitor/rfcomm.c
+++ b/monitor/rfcomm.c
@@ -387,23 +387,47 @@ static inline bool mcc_frame(struct rfcomm_frame *rfcomm_frame, uint8_t indent)
 }
 
 /* PDUs split across UIH frames, reassembled per DLCI as two connections
- * can use the same server channel.
+ * can use the same server channel. parse decodes the complete PDUs at the
+ * start of the buffer, e.g. obex_buf_parse().
  */
 #define MAX_DLCI_BUF 64
 
+/* Over an ERTM channel, data of a UIH frame carried by an SDU following
+ * one not received yet, kept sorted by stream position until it can be
+ * appended in stream order.
+ */
+#define MAX_DLCI_HELD 64
+
+struct dlci_held_data {
+	struct dlci_held_data *next;
+	uint32_t pos;
+	uint16_t len;
+	uint8_t data[];
+};
+
+struct dlci_buf_data;
+
+typedef void (*dlci_buf_parse_func_t)(struct dlci_buf_data *frag,
+					const struct l2cap_frame *frame,
+					uint32_t cur);
+
 struct dlci_buf_data {
 	uint16_t index;
 	uint16_t handle;
 	uint8_t dlci;
 	bool in;
+	dlci_buf_parse_func_t parse;
 	uint8_t *buf;
 	uint32_t len;
+	struct dlci_held_data *held;
+	unsigned int held_count;
 };
 
 static struct dlci_buf_data dlci_buf_list[MAX_DLCI_BUF];
 
 static struct dlci_buf_data *dlci_buf_get(uint16_t index, uint16_t handle,
-						uint8_t dlci, bool in)
+					uint8_t dlci, bool in,
+					dlci_buf_parse_func_t parse)
 {
 	int i, n = -1;
 
@@ -428,19 +452,36 @@ static struct dlci_buf_data *dlci_buf_get(uint16_t index, uint16_t handle,
 	dlci_buf_list[n].handle = handle;
 	dlci_buf_list[n].dlci = dlci;
 	dlci_buf_list[n].in = in;
+	dlci_buf_list[n].parse = parse;
 	dlci_buf_list[n].buf = NULL;
 	dlci_buf_list[n].len = 0;
+	dlci_buf_list[n].held = NULL;
+	dlci_buf_list[n].held_count = 0;
 
 	return &dlci_buf_list[n];
 }
 
-static void dlci_buf_reset(struct dlci_buf_data *frag)
+static void dlci_buf_clear(struct dlci_buf_data *frag)
 {
 	free(frag->buf);
 	frag->buf = NULL;
 	frag->len = 0;
 }
 
+static void dlci_buf_reset(struct dlci_buf_data *frag)
+{
+	struct dlci_held_data *held;
+
+	dlci_buf_clear(frag);
+
+	while ((held = frag->held)) {
+		frag->held = held->next;
+		free(held);
+	}
+
+	frag->held_count = 0;
+}
+
 /* Multiplexer initiator, from the SABM on DLCI 0 */
 #define MAX_RFCOMM_MUX 16
 
@@ -561,6 +602,166 @@ static uint16_t dlci_buf_new(uint32_t pos, uint16_t len, uint32_t cur)
 	return pos + len - cur;
 }
 
+static bool seq_before(uint32_t a, uint32_t b)
+{
+	return (int32_t) (a - b) < 0;
+}
+
+static bool dlci_buf_append(struct dlci_buf_data *frag, const void *data,
+								uint16_t len)
+{
+	uint8_t *buf;
+
+	buf = realloc(frag->buf, frag->len + len);
+	if (!buf)
+		return false;
+
+	memcpy(buf + frag->len, data, len);
+	frag->buf = buf;
+	frag->len += len;
+
+	return true;
+}
+
+/* Data at the same position, from the same SDU, stays in frame order */
+static bool dlci_buf_hold(struct dlci_buf_data *frag, uint32_t pos,
+					const void *data, uint16_t len)
+{
+	struct dlci_held_data *held, **p;
+
+	held = malloc(sizeof(*held) + len);
+	if (!held)
+		return false;
+
+	held->pos = pos;
+	held->len = len;
+	memcpy(held->data, data, len);
+
+	for (p = &frag->held; *p && !seq_before(pos, (*p)->pos);
+							p = &(*p)->next)
+		;
+
+	held->next = *p;
+	*p = held;
+	frag->held_count++;
+
+	return true;
+}
+
+/* Append the held data now in stream order, i.e. before the first
+ * position not received, or all of it once too much is held. Returns
+ * the number of frames appended, or -1 if the data was dropped.
+ */
+static int dlci_buf_release(struct dlci_buf_data *frag, uint32_t next)
+{
+	struct dlci_held_data *held;
+	bool all = frag->held_count > MAX_DLCI_HELD;
+	int count = 0;
+
+	while ((held = frag->held) && (all || seq_before(held->pos, next))) {
+		frag->held = held->next;
+		frag->held_count--;
+
+		if (!dlci_buf_append(frag, held->data, held->len)) {
+			free(held);
+			dlci_buf_reset(frag);
+			return -1;
+		}
+
+		free(held);
+		count++;
+	}
+
+	return count;
+}
+
+/* Decode the complete PDUs at the start of the reassembly buffer, the
+ * first cur bytes having already been shown with earlier frames.
+ */
+static void obex_buf_parse(struct dlci_buf_data *frag,
+				const struct l2cap_frame *frame, uint32_t cur)
+{
+	uint32_t pos = 0;
+
+	while (frag->len - pos >= 3) {
+		struct l2cap_frame pdu_frame = *frame;
+		uint16_t pdu_len = get_be16(frag->buf + pos + 1);
+
+		if (pdu_len < 3) {
+			/* Let obex_packet() report the invalid length */
+			uint32_t remaining = frag->len - pos;
+
+			if (remaining > UINT16_MAX)
+				remaining = UINT16_MAX;
+
+			pdu_frame.data = frag->buf + pos;
+			pdu_frame.size = remaining;
+			obex_packet(&pdu_frame, frag->dlci,
+					dlci_buf_new(pos, remaining, cur));
+			pos += remaining;
+			break;
+		}
+
+		if (frag->len - pos < pdu_len)
+			break;
+
+		pdu_frame.data = frag->buf + pos;
+		pdu_frame.size = pdu_len;
+		obex_packet(&pdu_frame, frag->dlci,
+					dlci_buf_new(pos, pdu_len, cur));
+
+		pos += pdu_len;
+	}
+
+	if (pos == frag->len) {
+		dlci_buf_clear(frag);
+		return;
+	}
+
+	if (cur < pos)
+		cur = pos;
+
+	if (frag->len > cur)
+		packet_hexdump(frag->buf + cur, frag->len - cur);
+
+	if (pos) {
+		memmove(frag->buf, frag->buf + pos, frag->len - pos);
+		frag->len -= pos;
+	}
+}
+
+/* Decode the data held for other DLCIs which the SDU in frame put back
+ * in stream order, by filling a gap or by being received after a lost
+ * frame was acknowledged.
+ */
+static void dlci_buf_flush(const struct l2cap_frame *frame)
+{
+	int i;
+
+	if (!frame->seq_valid)
+		return;
+
+	for (i = 0; i < MAX_DLCI_BUF; i++) {
+		struct dlci_buf_data *frag = &dlci_buf_list[i];
+
+		if (!frag->dlci || !frag->held ||
+				frag->index != frame->index ||
+				frag->handle != frame->handle ||
+				frag->in != frame->in ||
+				!seq_before(frag->held->pos, frame->seq_next))
+			continue;
+
+		if (dlci_buf_release(frag, frame->seq_next) < 0)
+			continue;
+
+		print_indent(6, COLOR_WHITE, "RFCOMM: ", "Reordered data",
+					COLOR_OFF, " dlci 0x%2.2x", frag->dlci);
+
+		/* All the data was shown with its frame */
+		frag->parse(frag, frame, frag->len);
+	}
+}
+
 static bool uih_frame(struct rfcomm_frame *rfcomm_frame, uint8_t indent)
 {
 	uint8_t credits;
@@ -569,8 +770,8 @@ static bool uih_frame(struct rfcomm_frame *rfcomm_frame, uint8_t indent)
 	uint8_t channel = RFCOMM_GET_CHANNEL(hdr->address);
 	uint8_t dlci = RFCOMM_GET_DLCI(hdr->address);
 	struct dlci_buf_data *frag;
-	uint8_t *buf;
-	uint32_t pos, cur;
+	uint32_t cur;
+	int count;
 
 	if (!channel)
 		return mcc_frame(rfcomm_frame, indent);
@@ -594,71 +795,54 @@ static bool uih_frame(struct rfcomm_frame *rfcomm_frame, uint8_t indent)
 		return true;
 	}
 
-	frag = dlci_buf_get(frame->index, frame->handle, dlci, frame->in);
+	frag = dlci_buf_get(frame->index, frame->handle, dlci, frame->in,
+							obex_buf_parse);
 	if (!frag) {
 		obex_packet(frame, dlci, frame->size);
 		return true;
 	}
 
-	buf = realloc(frag->buf, frag->len + frame->size);
-	if (!buf) {
-		dlci_buf_reset(frag);
-		obex_packet(frame, dlci, frame->size);
-		return true;
-	}
-
-	memcpy(buf + frag->len, frame->data, frame->size);
-	frag->buf = buf;
-	cur = frag->len;
-	frag->len += frame->size;
-
 	/* Bytes before cur were already shown with earlier frames */
-	pos = 0;
-
-	while (frag->len - pos >= 3) {
-		struct l2cap_frame pdu_frame = *frame;
-		uint16_t pdu_len = get_be16(frag->buf + pos + 1);
-
-		if (pdu_len < 3) {
-			/* Let obex_packet() report the invalid length */
-			uint32_t remaining = frag->len - pos;
-
-			if (remaining > UINT16_MAX)
-				remaining = UINT16_MAX;
+	cur = frag->len;
 
-			pdu_frame.data = frag->buf + pos;
-			pdu_frame.size = remaining;
-			obex_packet(&pdu_frame, dlci,
-					dlci_buf_new(pos, remaining, cur));
-			pos += remaining;
-			break;
+	if (!frame->seq_valid) {
+		if (!dlci_buf_append(frag, frame->data, frame->size)) {
+			dlci_buf_reset(frag);
+			obex_packet(frame, dlci, frame->size);
+			return true;
 		}
 
-		if (frag->len - pos < pdu_len)
-			break;
+		frag->parse(frag, frame, cur);
+		return true;
+	}
 
-		pdu_frame.data = frag->buf + pos;
-		pdu_frame.size = pdu_len;
-		obex_packet(&pdu_frame, dlci,
-					dlci_buf_new(pos, pdu_len, cur));
+	/* ERTM retransmissions may deliver SDUs out of stream order */
+	if (!dlci_buf_hold(frag, frame->seq_pos, frame->data, frame->size)) {
+		dlci_buf_reset(frag);
+		obex_packet(frame, dlci, frame->size);
+		return true;
+	}
 
-		pos += pdu_len;
+	if (!seq_before(frame->seq_pos, frame->seq_next) &&
+					frag->held_count <= MAX_DLCI_HELD) {
+		print_field("%*cHeld until previous frames are received",
+								indent, ' ');
+		packet_hexdump(frame->data, frame->size);
+		return true;
 	}
 
-	if (pos == frag->len) {
-		dlci_buf_reset(frag);
-	} else {
-		if (pos > cur)
-			packet_hexdump(frag->buf + pos, frag->len - pos);
-		else
-			packet_hexdump(frame->data, frame->size);
+	count = dlci_buf_release(frag, frame->seq_next);
+	if (count < 0)
+		return true;
 
-		if (pos) {
-			memmove(frag->buf, frag->buf + pos, frag->len - pos);
-			frag->len -= pos;
-		}
+	/* Data held from earlier frames was already shown */
+	if (count > 1) {
+		packet_hexdump(frame->data, frame->size);
+		cur = frag->len;
 	}
 
+	frag->parse(frag, frame, cur);
+
 	return true;
 }
 
@@ -812,4 +996,6 @@ void rfcomm_packet(const struct l2cap_frame *frame)
 	while (rfcomm.size)
 		l2cap_frame_pull(&rfcomm, &rfcomm,
 					rfcomm_frame_packet(&rfcomm));
+
+	dlci_buf_flush(frame);
 }
-- 
2.43.0

