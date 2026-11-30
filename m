Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029861;
	b=Z1fIqMaGAhEryUiX0PTe7l2yiL452OdSlA0xFCA4dPOBvHH8S4jhXNogy1qOTzoDLfCI
	 SLh5bmXd72gpooDB/07L7uTJNaKKYuJfbShN/zd/PLkxCtlhydmdAlz1qBAGcEthebRBJ
	 j72IC9Q5gXwI90yiTR4recx226eQrxQ7J7e68opVf5twA7NvjN69m+e4NiKfnatg/+HSS
	 KkSxyCR/naoAOhAOsmfxaYQJHvUfXT3Cd0bjdmLappCssRdnvgMO/1JjtR0M71StneO4Z
	 q/3l7ZjD1zKTUMGNDu419EjMxcbmNSp32wn/fzXWl+PpFBwHsYc0GhUuVW+vZ0uYLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029861;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Type:
	 Content-Transfer-Encoding;
	bh=wQzePTfe6JIaeVf1E+Asz0QzerhYWhsUM5EZ4OTiZtw=;
	b=JLGViIIXSztGUATFmqn9FTT2Wh/X53AZFiNlJlQOlKk9Q5G4L+sf4RcGgI13RozUp6vW
	 3rS0r6fpX791dk+kS4lDTge4vH5IQL7wKTPonilw6UyXkG692ozuWgLVEbn/DiILc8Q7u
	 o8qL23fX2rwe62VFQwBGjVpc0+Z33Yef/6ZEmw8kClk/3UEx9uzwdMc+7qXM6uDTyavgK
	 GaJWiGIJKkaYCmumRtUQwqP8vU9r5ROpVmd5WPXhdGLV1uVzcImKi84EQU9DK0ZAG1tIG
	 WjAehM+50DHodaqgTQFVxivxjX+HFUGhJeSHVJZRsczWeqkZrCBbwuPNYCSsFnZByvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=M8aJxPfT;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811E4606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 09:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811E4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=M8aJxPfT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796029858;
	bh=uVA/1EQw6J3h7d7lwCJFBgSgaJNJtcsq/HQZbnzblIA=;
	h=From:To:Subject:Date:From;
	b=M8aJxPfT60fL6nv4imNAR1dTSJNXb59oYb6BJaomh7Zc2HqH7JigOqSRO9gb0yajA
	 AjpuMH4PA3+iP42cvxIXCIW/iOmwXmYovEzqiY3XVsNwc+8E4sbJ7fLYET904kbHrs
	 QO8rr+M2sN9dOnp2mHlxO70W56hJWJdB7GDzSxgfH/FtEvpyWPCKyGe0JLeJpkm/S0
	 pLCbwTATpYaFMbSKiB2FQ9h4MTM6Qe+QSctW19JxjkPZg4+ni1WxMfM4IeSohNTQeL
	 bsEBxHXXNHhwK+MqVCE28UojXaOcHqWC+jwTg3jMjNzteDbuIetKxmckhEZDp/M1c4
	 bMiQud4+Pjx0g==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7F8DD17E054F
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:10:58 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v6 0/6] monitor: Add an OBEX protocol decoder to btmon
Date: Mon, 30 Nov 2026 10:10:46 +0100
Message-ID: <20261130091052.383139-1-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

btmon currently hexdumps all OBEX traffic (RFCOMM and L2CAP GOEP), making
PBAP/MAP/BIP/OPP sessions hard to follow in a trace. This series adds a
dedicated OBEX dissector (monitor/obex.c) and wires it into the RFCOMM,
L2CAP and SDP monitors.

Patch 1 adds the core decoder: opcodes, response codes, CONNECT/SETPATH
fixed fields, all generic header IDs, BIP's IMG-Handle/IMG-Descriptor
extension headers, and Target/Who UUID recognition for the well known
OBEX profiles.
It tracks sessions on both RFCOMM (learned from SDP
ProtocolDescriptorList) and L2CAP (a dynamically negotiated PSM
learned from the GoepL2capPsm SDP attribute), keyed
direction-independently so CONNECT requests and responses are correctly
matched to the same session.

Patch 2 adds per-profile Application Parameters (Tag/Len/Value) decoding
for PBAP, MAP and BIP, replacing the generic 'Tag 0xNN len N' hexdump with
named, typed values, using the profile learned from each session's
Target/Who header.

Patch 3 adds SDU reassembly for L2CAP ERTM/Streaming mode, since OBEX PDUs
routinely span multiple SAR fragments; without it, any segmented PDU
failed to parse ('frame too short'). Reassembled PDUs are decoded once, on
the End fragment, while raw per-fragment hexdumps are kept for
Start/Continuation fragments so no bytes are lost from the trace.

Sample decode, a PBAP CONNECT followed by a GET with Application
Parameters:

OBEX: Connect (0x00) final 1 len 35
   Version: 1.0
   Flags: 0x00
   Max Packet Length: 8087
   Target: Phonebook Access (PBAP)
   Application Parameters: [len 6]
     Supported Features: 1023 (0x000003ff)
...
OBEX: Get (0x03) final 1 len 87
   Connection ID: 1 (0x00000001)
   Single Response Mode: 1 (0x01)
   Name: telecom/fav.vcf
   Type: x-bt/phonebook
   Application Parameters: [len 21]
     Format: 1 (0x01)
     Max List Count: 65535 (0xffff)
     Filter: 0x0000000018b111af
     List Start Offset: 0 (0x0000)

v1->v2: Fix commit title issue
v2->v3: Address review feedback:
  - Patch 2 (OBEX protocol decoder): fix a possible uint32_t overflow in
    the SDP element-length parsing, fix obex_de_uuid16() extracting the
    short value from the wrong half of a 32-bit UUID, and stop treating
    L2CAP PSM 0x1001 as always running OBEX.
  - Patch 3 (PBAP/MAP/BIP Application Parameters): clear the learned
    profile classification on session/channel/handle teardown and on a
    new CONNECT, so a later session can't inherit a stale profile.
  - Patch 4 (L2CAP SDU reassembly, retitled): track the expected TxSeq
    per direction to discard retransmitted/duplicate fragments and stop
    reassembling past a lost fragment, and fix l2cap_sdu_reassemble()
    reporting success on an End fragment with no buffered Start, which
    could free a borrowed packet buffer.
  - New patch 5: trim the trailing RFCOMM FCS byte from the payload
    handed to upper layer dissectors, and skip credit-only UIH frames.
  - New patch 6: reassemble OBEX PDUs split across several RFCOMM UIH
    frames, since the RFCOMM MTU is typically smaller than the maximum
    OBEX PDU length.
v3->v4: Address review feedback:
  - Patch 1 (L2CAP FCS): apply an FCS value requested by a Config
    Request on a successful, option-free Config Response too.
  - Patch 2 (OBEX protocol decoder): fix the disconnect handler's
    swapped SCID/DCID session resolution, stop obex_remove_channel()
    from dropping the SDP-learned channel mapping so a reconnect on
    the same ACL link doesn't need SDP repeated, validate 128-bit
    UUIDs against the Bluetooth Base UUID before treating them as
    16-bit assigned numbers, recognize OBEX running directly over a
    dedicated L2CAP PSM (e.g. BIP's AVRCP Cover Art), only trust a
    GOEP L2CAP PSM attribute once the record is confirmed to speak
    OBEX, and decode UTF-16 surrogate pairs correctly.
  - Patch 3 (PBAP/MAP/BIP Application Parameters): document why
    obex_remove_channel() keeps the channel mapping, and use a
    channel-zero check consistently to detect free profile slots.
  - Patch 6 (OBEX PDU reassembly over RFCOMM): free a handle's
    reassembly buffers when the ACL link itself is disconnected
    without a per-channel RFCOMM DISC/DM, and widen the reassembly
    length/position tracking to avoid truncating a malformed
    declared length's remaining byte count.
v4->v5: Address review feedback:
  - Patch 1 (L2CAP FCS): discard a pending requested FCS value when
    its Config Request is rejected with Unknown Options, so a later
    unrelated successful Config Response doesn't apply it.
  - Patch 2 (OBEX protocol decoder): use the processed frame's
    data/size, not the original pre-FCS-strip/pre-reassembly packet
    parameters, in the default-PSM hexdump fallback.
  - Patch 4 (L2CAP SDU reassembly): track the TxSeq of the Start
    fragment that began the in-progress SDU and compare a new Start
    fragment against it, so a retransmitted duplicate of that Start
    fragment doesn't needlessly discard the already-buffered
    Continuation fragments.
  - Patch 5 (RFCOMM UIH length/credit handling): bound the payload
    handed to uih_frame()/mcc_frame() by the UIH frame's own declared
    hdr.length, so an L2CAP PDU carrying more than one multiplexed
    RFCOMM frame doesn't leak the next frame's bytes into this
    frame's payload.
  - Patch 6 (OBEX PDU reassembly over RFCOMM): hexdump an
    incomplete, still-buffered PDU's own payload instead of showing
    nothing, key the reassembly buffer and OBEX session state on the
    full DLCI instead of just the server channel number, clear every
    data channel's OBEX state on a DLCI 0 (multiplexer) or RFCOMM
    L2CAP transport teardown, and bounds-check a chan_list[] index
    derived from an unresolved CID before dereferencing it.
v5->v6: Address review feedback:
  - Patch 1 (L2CAP FCS): only apply a Config Response's FCS option on
    a definitively successful result instead of on any response, and
    extend discarding a pending requested FCS value to any final
    failure result (not just Unknown Options), leaving it alone while
    the result is Pending or the response is a non-final fragment.
  - Patch 2 (OBEX protocol decoder): special-case the SDP Nil type to
    a zero data length in obex_de_next(), instead of the 1 byte it
    shares with 8-bit Int/UInt, so scanning a Nil-valued attribute
    doesn't desync.
  - Patch 4 (L2CAP SDU reassembly): replace the "only check the
    immediately preceding TxSeq" duplicate check with a
    wraparound-aware range check covering every already-received
    fragment, so a retransmission of an earlier (not just the most
    recent) fragment doesn't wrongly discard the buffered SDU.
  - Patch 6 (OBEX PDU reassembly over RFCOMM): track which device
    sent the DLCI 0 SABM establishing each ACL's RFCOMM multiplexer
    session, and have obex_channel()/obex_add_channel() skip a
    channel-number match whose stored role disagrees with the live
    session's, so a server channel number reused independently by
    each peer isn't confused between them; add l2cap_remove_handle()
    to release a handle's chan_list[] entries (and SAR reassembly
    buffers) on HCI Disconnection Complete without a per-channel
    L2CAP Disconnection Response.

Frédéric Danis (6):
  monitor: Strip trailing L2CAP FCS before upper layer dissectors
  monitor: Add OBEX protocol decoder
  monitor: Decode PBAP/MAP/BIP Application Parameters tags
  monitor: Reassemble L2CAP ERTM/Streaming SDUs
  monitor: Fix RFCOMM UIH frame length and credit-only handling
  monitor: Reassemble OBEX PDUs split across RFCOMM UIH frames

 Makefile.tools   |    1 +
 monitor/l2cap.c  |  541 +++++++++++++++-
 monitor/l2cap.h  |    4 +
 monitor/obex.c   | 1602 ++++++++++++++++++++++++++++++++++++++++++++++
 monitor/obex.h   |  121 ++++
 monitor/packet.c |    7 +-
 monitor/rfcomm.c |  330 +++++++++-
 monitor/sdp.c    |   12 +-
 8 files changed, 2583 insertions(+), 35 deletions(-)
 create mode 100644 monitor/obex.c
 create mode 100644 monitor/obex.h

-- 
2.43.0

