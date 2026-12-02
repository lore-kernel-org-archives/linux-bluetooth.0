Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223147;
	b=wfNCtdV+zkoyVPRjHAqj94IOJhVD4Ko/l9Vo1Cr86PCfSNZcVG4i/QQi6i4dFRKCpMBe
	 MtegaDnY0FzX12XVwEnHb7Rjrx9Fqb3NJikm/RSL9u5jgpys6TgUV4SaYRWF1lT2pRcgr
	 1ee/sOUFRMvSgZsMSzJw/8vqspQN3Y4ulmVqx3foB74LAJacEx7NXRwvA1RfPnbZCh2As
	 +3IPoNPbTSRtLcKwYXu0cJq6zo7s+WmsuQLgF0+nMkWOQ6hKxdXEMNzJi51Dnz6jsRVAA
	 /cVTNTzZUg9v93do8WmuXL9SKbKuB7EIO65EC7BwRPbubd0LGULqf7MtyV23GTRxhmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223147;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ipPeFhgBSSq0f0pAjgOqRc4tR4e14uNkGCQnwow5yhs=;
	b=5PxlCrCuJ+UdaabgexT2KLTs0APZH26lB59QBTaYazE3tg7U8XS+YNHFX12cTKSzrcxI
	 HRfrYg26wqTqvvT/beYNgYsXb1cTYTqcZu2AI1/OP2v7qH6o94oE2OG9ajjBZGKcknDmg
	 +URgJq8qSwFXBAq+W218xIvsZcZp/R1sdLcT9PkQkkjt/Wvbr/hw2gtcQyuC6/iTgN0TP
	 +pXZJ5usYxyGoYWbDqSJiCxR977Gir/X5GnQa0KoeX9l3DEXqd0WxVIzn3xQ03H+1xYpm
	 Oa3MxigQk/dckvf3gAUuseMmMf/q2C1XLbfUm0McReThrlyDXnGAl00VXIrS2a5Em1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="GMwcid/R";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B308606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 14:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B308606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GMwcid/R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796223145;
	bh=u0q/JOA0NMpmxKVD5J99Rg3SB8PFCjHP/SLCE0DVD+w=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=GMwcid/REDkVEc7H7LccS3ozI8wAgDM0dptUzKLN9ej8LMJVv6mmhODsUWpou2xN/
	 X07F7OQbLx8XymqezlvIto1DE3AxNGv1plxa5kG+KNDAz+wgYGqf0HNkQltMsm2OxJ
	 SPEUP23gwcCUCD+0Xb0S2DvRorBhTvVmv5pu1WDdIc8XhyykiHB3NPydc1MOQTTo5C
	 suVJtkdL3o1rn8PTb0b4elwDt3hUAUWx1xoKnjR3vtzeJYFFAKTdkVTDlvuvfOMtFW
	 3bFsMGTsa25rQ7FqSIb+evqxDlNAK8cQIz7MAlL4c1mIcTRljk89/O4gKho/ncdxJ+
	 WAjK1PFVFwn+A==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 09D1F17E09D8
	for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 15:52:25 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 1/6] monitor: Strip trailing L2CAP FCS before upper layer dissectors
Date: Wed,  2 Dec 2026 15:52:14 +0100
Message-ID: <20261202145219.834372-2-frederic.danis@collabora.com>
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

From: Frédéric Danis <frederic.danis.oss@gmail.com>

ERTM/Streaming mode I-frames append a 2-byte FCS after the payload,
which was never stripped before handing the frame to protocol
dissectors (OBEX, RFCOMM, SDP, ...). OBEX's own PDU length enforcement
was masking this as spurious "Trailing data" on every ERTM frame, two
bytes that are actually the L2CAP checksum, not protocol payload.

Track the negotiated FCS option per channel (defaulting to the 16-bit
FCS enabled by the Core Spec unless a peer explicitly negotiates "No
FCS"), and trim the trailing 2 bytes off ERTM/Streaming mode frames
before dispatching to the PSM-specific dissector.

Convert the wire Config Response result to host byte order before
comparing it against the Pending (0x0004) and Unknown Options (0x0003)
values, and before deciding whether the response is successful; on a
big-endian host the raw little-endian encoding compared incorrectly,
e.g. treating a Pending (0x0004) response as a final failure.

Discard a channel's pending "No FCS" request if its Config Response
ends in any final failure result (Unacceptable Parameters, Rejected,
Unknown Options, Flow Spec Rejected), so a later, unrelated successful
Config Response in the same renegotiation doesn't apply the rejected
value and wrongly stop stripping the FCS; leave it alone while the
result is still Pending or the response is a non-final fragment.

Stage a Config Response's own FCS option across fragments instead of
applying it as soon as a fragment's result reads Success, and commit
it only once the final fragment's result is known; a non-final
fragment carrying a Success result no longer changes the channel's FCS
mode ahead of a later fragment that actually rejects the configuration.

Assisted-by: Claude:claude-sonnet-5
---
v3->v4:
  - Track the FCS value requested by a Config Request and apply it on
    a successful Config Response that doesn't repeat it (a successful
    response need not repeat accepted options), instead of only
    reading the FCS option when the response itself carries it.
v4->v5:
  - Discard a pending requested FCS value when its Config Request is
    rejected with Unknown Options (discard_req_fcs()), so a later,
    unrelated successful Config Response in the same renegotiation
    doesn't apply the rejected value.
v5->v6:
  - Extend discard_req_fcs() to any final failure result (Unacceptable
    Parameters, Rejected, Flow Spec Rejected), not just Unknown
    Options, leaving the pending value alone while the result is
    Pending or the response is a non-final fragment.
  - Only apply a Config Response's FCS option (print_config_options())
    on a definitively successful result, instead of on any response,
    so a failed negotiation doesn't change the channel's tracked FCS
    mode.
v6->v7:
  - Compare the Config Response result against le16_to_cpu(pdu->result)
    instead of the raw wire value, so a big-endian host no longer
    misreads e.g. a Pending (0x0004) response as a final failure.
  - Stage a Config Response's own FCS option (rsp_fcs) instead of
    applying it as soon as a fragment's result reads Success, and
    commit it with the rest of the response's final result handling,
    so a non-final fragment reading Success no longer changes the
    channel's FCS mode ahead of a later fragment that actually rejects
    the configuration.

 monitor/l2cap.c | 266 +++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 261 insertions(+), 5 deletions(-)

diff --git a/monitor/l2cap.c b/monitor/l2cap.c
index ddc2388d5..2f1881dfc 100644
--- a/monitor/l2cap.c
+++ b/monitor/l2cap.c
@@ -100,6 +100,9 @@ struct chan_data {
 	uint8_t  ext_ctrl;
 	uint8_t  seq_num;
 	uint16_t sdu;
+	uint8_t  fcs;
+	int8_t   req_fcs;
+	int8_t   rsp_fcs;
 	struct packet_latency tx_l;
 };
 
@@ -158,6 +161,14 @@ static void assign_scid(const struct l2cap_frame *frame, uint16_t scid,
 	chan_list[n].ctrlid = ctrlid;
 	chan_list[n].mode = mode;
 
+	/* 16-bit FCS is the default for ERTM/Streaming mode unless the
+	 * peer explicitly negotiates "No FCS" via the FCS configuration
+	 * option (see assign_rsp_fcs()/apply_rsp_fcs()).
+	 */
+	chan_list[n].fcs = 1;
+	chan_list[n].req_fcs = -1;
+	chan_list[n].rsp_fcs = -1;
+
 	chan_list[n].seq_num = seq_num;
 }
 
@@ -255,6 +266,191 @@ static void assign_mode(const struct l2cap_frame *frame,
 	}
 }
 
+/* Record the FCS value requested by a Config Request, so it can be
+ * applied on a successful Config Response even if that response omits
+ * the FCS option (a successful response need not repeat accepted
+ * options).
+ */
+static void assign_req_fcs(const struct l2cap_frame *frame,
+					uint8_t fcs, uint16_t dcid)
+{
+	int i;
+
+	for (i = 0; i < MAX_CHAN; i++) {
+		if (chan_list[i].index != frame->index)
+			continue;
+
+		if (chan_list[i].handle != frame->handle)
+			continue;
+
+		if (frame->in) {
+			if (chan_list[i].scid == dcid) {
+				chan_list[i].req_fcs = fcs;
+				break;
+			}
+		} else {
+			if (chan_list[i].dcid == dcid) {
+				chan_list[i].req_fcs = fcs;
+				break;
+			}
+		}
+	}
+}
+
+/* Apply a previously requested FCS value on a successful Config
+ * Response, in case the response is option-free.
+ */
+static void apply_req_fcs(const struct l2cap_frame *frame, uint16_t scid)
+{
+	int i;
+
+	for (i = 0; i < MAX_CHAN; i++) {
+		if (chan_list[i].index != frame->index)
+			continue;
+
+		if (chan_list[i].handle != frame->handle)
+			continue;
+
+		if (frame->in) {
+			if (chan_list[i].scid == scid) {
+				if (chan_list[i].req_fcs >= 0)
+					chan_list[i].fcs = chan_list[i].req_fcs;
+				break;
+			}
+		} else {
+			if (chan_list[i].dcid == scid) {
+				if (chan_list[i].req_fcs >= 0)
+					chan_list[i].fcs = chan_list[i].req_fcs;
+				break;
+			}
+		}
+	}
+}
+
+/* Discard a pending FCS value requested by a Config Request that ends
+ * in a final failure response (Unacceptable Parameters, Rejected,
+ * Unknown Options, Flow Spec Rejected), so a later, unrelated
+ * successful Config Response in the same renegotiation (sent without
+ * repeating the option) doesn't apply the rejected value. Left alone
+ * on Pending or on a continuation response, since the result isn't
+ * final yet there.
+ */
+static void discard_req_fcs(const struct l2cap_frame *frame, uint16_t scid)
+{
+	int i;
+
+	for (i = 0; i < MAX_CHAN; i++) {
+		if (chan_list[i].index != frame->index)
+			continue;
+
+		if (chan_list[i].handle != frame->handle)
+			continue;
+
+		if (frame->in) {
+			if (chan_list[i].scid == scid) {
+				chan_list[i].req_fcs = -1;
+				break;
+			}
+		} else {
+			if (chan_list[i].dcid == scid) {
+				chan_list[i].req_fcs = -1;
+				break;
+			}
+		}
+	}
+}
+
+/* Stage an FCS option carried by a Config Response fragment. Unlike
+ * assign_fcs(), this doesn't take effect immediately: a non-final
+ * fragment's result can read Success even though a later fragment of
+ * the same response ends the negotiation in failure, so the value is
+ * only committed by apply_rsp_fcs() once the final result is known.
+ */
+static void assign_rsp_fcs(const struct l2cap_frame *frame,
+					uint8_t fcs, uint16_t dcid)
+{
+	int i;
+
+	for (i = 0; i < MAX_CHAN; i++) {
+		if (chan_list[i].index != frame->index)
+			continue;
+
+		if (chan_list[i].handle != frame->handle)
+			continue;
+
+		if (frame->in) {
+			if (chan_list[i].scid == dcid) {
+				chan_list[i].rsp_fcs = fcs;
+				break;
+			}
+		} else {
+			if (chan_list[i].dcid == dcid) {
+				chan_list[i].rsp_fcs = fcs;
+				break;
+			}
+		}
+	}
+}
+
+/* Commit a staged Config Response FCS option on a final successful
+ * result.
+ */
+static void apply_rsp_fcs(const struct l2cap_frame *frame, uint16_t scid)
+{
+	int i;
+
+	for (i = 0; i < MAX_CHAN; i++) {
+		if (chan_list[i].index != frame->index)
+			continue;
+
+		if (chan_list[i].handle != frame->handle)
+			continue;
+
+		if (frame->in) {
+			if (chan_list[i].scid == scid) {
+				if (chan_list[i].rsp_fcs >= 0)
+					chan_list[i].fcs = chan_list[i].rsp_fcs;
+				break;
+			}
+		} else {
+			if (chan_list[i].dcid == scid) {
+				if (chan_list[i].rsp_fcs >= 0)
+					chan_list[i].fcs = chan_list[i].rsp_fcs;
+				break;
+			}
+		}
+	}
+}
+
+/* Discard a staged Config Response FCS option on a final failure
+ * result, so it isn't mistakenly committed by a later, unrelated
+ * successful response in the same renegotiation.
+ */
+static void discard_rsp_fcs(const struct l2cap_frame *frame, uint16_t scid)
+{
+	int i;
+
+	for (i = 0; i < MAX_CHAN; i++) {
+		if (chan_list[i].index != frame->index)
+			continue;
+
+		if (chan_list[i].handle != frame->handle)
+			continue;
+
+		if (frame->in) {
+			if (chan_list[i].scid == scid) {
+				chan_list[i].rsp_fcs = -1;
+				break;
+			}
+		} else {
+			if (chan_list[i].dcid == scid) {
+				chan_list[i].rsp_fcs = -1;
+				break;
+			}
+		}
+	}
+}
+
 static int get_chan_data_index(const struct l2cap_frame *frame)
 {
 	int i;
@@ -797,7 +993,8 @@ static void print_unknown_options(const struct l2cap_frame *source,
 }
 
 static void print_config_options(const struct l2cap_frame *frame,
-				uint8_t offset, uint16_t cid, bool response)
+				uint8_t offset, uint16_t cid, bool response,
+				bool success)
 {
 	const uint8_t *data = frame->data + offset;
 	uint16_t size = frame->size - offset;
@@ -882,6 +1079,22 @@ static void print_config_options(const struct l2cap_frame *frame,
 					get_le16(data + consumed + 9));
 			break;
 		case 0x05:
+			if (response) {
+				/* Only a successful result accepts the
+				 * proposed FCS value; a failed response
+				 * (e.g. Unacceptable Parameters, Pending)
+				 * doesn't change the channel's FCS mode.
+				 * The caller commits (or discards) this
+				 * staged value once the final fragment's
+				 * result is known.
+				 */
+				if (success)
+					assign_rsp_fcs(frame,
+							data[consumed + 2],
+									cid);
+			} else
+				assign_req_fcs(frame, data[consumed + 2], cid);
+
 			switch (data[consumed + 2]) {
 			case 0x00:
 				str = "No FCS";
@@ -1178,20 +1391,53 @@ static void sig_config_req(const struct l2cap_frame *frame)
 
 	print_cid("Destination", pdu->dcid);
 	print_config_flags(pdu->flags);
-	print_config_options(frame, 4, le16_to_cpu(pdu->dcid), false);
+	print_config_options(frame, 4, le16_to_cpu(pdu->dcid), false, false);
 }
 
 static void sig_config_rsp(const struct l2cap_frame *frame)
 {
 	const struct bt_l2cap_pdu_config_rsp *pdu = frame->data;
+	bool final = !(le16_to_cpu(pdu->flags) & 0x0001);
+	uint16_t result = le16_to_cpu(pdu->result);
+	bool success = result == 0x0000;
 
 	print_cid("Source", pdu->scid);
 	print_config_flags(pdu->flags);
 	print_config_result(pdu->result);
-	if (pdu->result == 0x0003)
+	if (result == 0x0003) {
+		/* Unknown Options: the rejected Config Request (and any
+		 * FCS value it proposed) won't take effect, unless this
+		 * is a non-final fragment of a continued response, in
+		 * which case the result isn't final yet.
+		 */
+		if (final)
+			discard_req_fcs(frame, le16_to_cpu(pdu->scid));
 		print_unknown_options(frame, 6);
-	else
-		print_config_options(frame, 6, le16_to_cpu(pdu->scid), true);
+	} else {
+		/* Any FCS option carried by this response fragment is only
+		 * staged (see print_config_options()); it is committed or
+		 * discarded below once the final fragment's result is
+		 * known, rather than as soon as a non-final fragment's
+		 * result happens to read Success.
+		 */
+		print_config_options(frame, 6, le16_to_cpu(pdu->scid), true,
+								success);
+
+		/* Any other final failure result (Unacceptable Parameters,
+		 * Rejected, Flow Spec Rejected) also means the proposed FCS
+		 * value won't take effect; only Pending leaves it undecided
+		 * until a later, final response.
+		 */
+		if (final) {
+			if (success) {
+				apply_req_fcs(frame, le16_to_cpu(pdu->scid));
+				apply_rsp_fcs(frame, le16_to_cpu(pdu->scid));
+			} else if (result != 0x0004) {
+				discard_req_fcs(frame, le16_to_cpu(pdu->scid));
+				discard_rsp_fcs(frame, le16_to_cpu(pdu->scid));
+			}
+		}
+	}
 }
 
 static void sig_disconn_req(const struct l2cap_frame *frame)
@@ -2740,6 +2986,16 @@ void l2cap_frame(uint16_t index, bool in, uint16_t handle, uint16_t cid,
 			}
 
 			display_printf("\n");
+
+			/* ERTM/Streaming mode frames carry a trailing 2-byte
+			 * FCS (unless explicitly negotiated off via the FCS
+			 * configuration option) that is not part of the
+			 * upper layer payload.
+			 */
+			chan = get_chan(&frame);
+			if (chan && chan->fcs && frame.size >= 2)
+				frame.size -= 2;
+
 			break;
 		}
 
-- 
2.43.0

