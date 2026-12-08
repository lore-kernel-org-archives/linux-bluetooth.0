Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723025;
	b=3Dj2KxmDYIwYxno5etMBikaiLSTWJ7Z8T5B321YN/y3U9LZ13M8fTnCdmW+I2GQXBfrU
	 JUuDNjExAKVWBA/fNYsaOuavQ9eiqLS6cling1Ahs96qVZFgXW1cVRpA6stTIgU4E7LRY
	 iz9a25v0UWrn8yFmvUMQDHTGRurPqih+S1YoFgtSg0BfoYjBSflAfEkWQMThqMt4pXFD0
	 EhFbevK4/C4Pf/zKWvWqEbYpnpcJH1pFF3Su4k6YlxYstxgWwHEgVg4B9CRwKWRpex925
	 HxOxZT7+ZNxrzS7Tir7AKPlxG/00rFpVccnfkcx3ipPLaVT1OucB11sW2L+LQS6MPnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723025;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pz+BZ+Kr0DcUUKpB5EqwF7dYOO1k/G824o7nXLSgS3E=;
	b=x2KI7R9rsz6pHxVyLyVFJXoWnZhKpXPzkQCfbxDJfyUPkeWt/P/aOWc+iBYYspcMzrJ0
	 B2sppndOU86nSysAx2UoRTYVI9L91gqdYsu82MD2dD3FmtmSLl7FEFlacfpg0PDWcKDRi
	 5T05i0CWPikPbGH7q4XFv2+129JYe/Okv8O+bNZbU7pYUTjWTYDSHNiKtGbq/VPe/Rkje
	 MN80IS+awENEz6MJPFY+E7KD3VvTPJ98140oHbycR//12rCb7SdKghQa0byHjpEZdu5MI
	 SyGLprm/jr0jxuSn17DQPNPcT6seO+JUWOBohwSdLZP9BH1P55o1TGTrPEhLIsTQIxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeSflcyC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99986606A31D;
	Tue,  8 Dec 2026 09:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeSflcyC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796723025;
	b=00bnaTggJQClyKcpfaiu6khMQxUgsX2LHbVW5+RobgQVenSWUxpJGX3fJ6A1dA2r4f1J
	 iLznyWegA5643aG/DEVZY9sus1GIBC+7pvTlXfKeyDnchiBHutpct7HwpMDz2OsWw3PEA
	 5+eYMw9pFBCxjWe0c8e6qYiN+SFE96CglVZixA//xaYATqkhm+8yVF2CzS//VPG/PXr7f
	 IWHD7OBSWssXinn/A9NMgkAdmLXbMCMOeOmhAYr4L5jVVzfRRPVKaKamfwNQlwJMNtFeg
	 /rsm86+3DkdA4KtAsrbqRVRgE0KKAuABsLpmFtOxr8FzI1YwJj4Z3nH3cFvc+Cc/kQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796723025;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pz+BZ+Kr0DcUUKpB5EqwF7dYOO1k/G824o7nXLSgS3E=;
	b=RETy5aQgCebq5udrdoTj0VmVOKH6+OYkvoiTwnViB3Ywc79vPrLIiyBiJxhp6HFf+Hig
	 fUOn3OcLiHTh6VWNFnc+i5+h48dPzgzngP20N5LSOEaKAtb/SZSuchdBM7Kz2PnKYd7Qz
	 1k2ytN/4WKEuUOQN3NicoUAGM/J6kaAnUyLMKw7fcyJEMdp4YvQeB2Q17h5K7xYeIyxZ9
	 Sn8W224IukMWwFUpLw5wygPzCAZKIbB5IBunrvwu9SMYjpdujWnWfcXYvK2bAw1ux6CTn
	 zuJb7hmuexwpxZgLQ2wO1T9oHuGnOMK7pJj0TXC2AUqSmvTi9tz9aqU3UNZOnVyckwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A00F11F0092B;
	Tue,  8 Dec 2026 09:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723025;
	bh=Pz+BZ+Kr0DcUUKpB5EqwF7dYOO1k/G824o7nXLSgS3E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GeSflcyC9YLKVlYiHYUmonP2m7kM/PLCDmCk3P4zd4Tc/KZfF85w62y/ArW/eDxCj
	 SNN4+4fPFFuQJSPQupa3sd+BkB5XVa2cOeMptupK4VElu5w283l4xNqtuihy966p+e
	 2Lr7mySODqtWIE/l13SEfACiTfjCtip1TeSVQbTZrUHj1YT8uKI7lvRboWAvA2m7QD
	 BHBv4/pVLVB2O3kU+JrFosQShbVIJLFMutaPToWjorAjF3EG0H/6Xh9Aa7NEQGB+n2
	 1WypTmdrTPHLrWYymrQj3pdZ+FTxbv6tG2g++EEhHh3zrSLf+sCogNtuymvsxpf0Ap
	 y02LYYd+MSuOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21F2251256;
	Tue,  8 Dec 2026 09:43:44 +0000 (UTC)
From: Andrea Mastellone via B4 Relay <devnull+artu72.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 10:43:00 +0100
Subject: [PATCH v2] Bluetooth: L2CAP: Accept LE Flow Control Credit with
 identifier 0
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
Message-Id: <20261208-l2cap-le-credits-ident0-v2-1-780a8b035007@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNTQ6DIBBA4auQWTsNYKXKqvdoXCCMOol/AWPaG
 O7e1At0+xbfOyFRZEpgxQmRDk68LmCFLgT40S0DIQewArTURmlpcNLebTgR+kiB94QcaNkl1ve
 qJFnVD+UdFAK2SD2/L/nVFgJGTvsaP9foUL/63zwUKgym7Luma2oi+Rxmx9PNrzO0OecvxypWd
 b4AAAA=
X-Change-ID: 20261206-l2cap-le-credits-ident0-8453e05871ca
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Kyle Pepper <cochcoder@proton.me>, Andrea Mastellone <artu72@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796723023; l=3530;
 i=artu72@gmail.com; s=20261206; h=from:subject:message-id;
 bh=y0INKD7odPAVuAdbKJX2cPDZ/ZL4K4KZMpoBfOfq9QQ=;
 b=0dGo6Q0RzoiUTB4dYrYXHIt9bHcqujSAn02RbhFeWQX5UjDVsgu1wZ94c7qz1MIAKekSozWip
 HLMb0B94fwFBpwjY+8nbzoTELUEh7UVzA8BbnzFtGJB5j4KbQBFTKYg
X-Developer-Key: i=artu72@gmail.com; a=ed25519;
 pk=jWLAt9/65Fgvz8ecvhTzVp77J6wfTvGJvODuF5MRSTo=
X-Endpoint-Received: by B4 Relay for artu72@gmail.com/20261206 with
 auth_id=1772
X-Original-From: Andrea Mastellone <artu72@gmail.com>
Reply-To: artu72@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrea Mastellone <artu72@gmail.com>

Some devices let the identifier of their LE signalling commands wrap
from 0xff to 0x00. Cochlear Nucleus 7 and Nucleus 8 sound processors
do so while streaming over ASHA: they return credits with an LE Flow
Control Credit packet (2 credits every 40 ms), so one packet in 256,
about every 10 seconds, has identifier 0x00.

l2cap_le_sig_channel() drops any command with identifier 0x00 as
corrupted. For LE Flow Control Credit this silently loses the credits:
the host sends fewer packets than the device expects, and after a few
lost packets tx_credits stays at 0, the channel is suspended for good
and send() returns -EAGAIN while the device believes it has granted
credits. The audio stream stalls within minutes.

Identifier 0x00 is not valid, but LE Flow Control Credit has no
response, so the identifier is not needed to process it. The Android
Bluetooth stack does not check the identifier of LE signalling commands
at all, which is why these devices work with phones.

Accept identifier 0x00 for L2CAP_LE_CREDITS only; other commands are
still dropped.

If processing such a packet fails, for example because its channel has
just been closed, log the error as before but do not send a Command
Reject: it would have to echo identifier 0x00.

Tested with an Intel AX210 streaming to both processors. On 7.3.6,
every credit packet that the kernel did not apply (17 of 4231 and 19
of 4842, traced with bpftrace) had identifier 0x00, and a channel
stalled after a lost packet. With this patch on 7.3.7, all 8178 and
8160 credit packets of a 5 minute stream were applied, including 31
and 30 with identifier 0x00, and no stall occurred.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Andrea Mastellone <artu72@gmail.com>
---
Changes in v2:
- Don't send a Command Reject with identifier 0x00 when processing the
  credits fails, e.g. for a channel that was just closed (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com
---
 net/bluetooth/l2cap_core.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a..63c784aee 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -6214,7 +6214,13 @@ static inline void l2cap_le_sig_channel(struct l2cap_conn *conn,
 
 	BT_DBG("code 0x%2.2x len %d id 0x%2.2x", cmd->code, len, cmd->ident);
 
-	if (len != skb->len || !cmd->ident) {
+	/* Identifier 0x00 is invalid, but some devices let their identifier
+	 * counter wrap to it. LE Flow Control Credit has no response, so the
+	 * identifier is not needed to process it, and dropping the packet
+	 * loses the credits, which eventually stalls the channel.
+	 */
+	if (len != skb->len ||
+	    (!cmd->ident && cmd->code != L2CAP_LE_CREDITS)) {
 		BT_DBG("corrupted command");
 		goto drop;
 	}
@@ -6225,6 +6231,10 @@ static inline void l2cap_le_sig_channel(struct l2cap_conn *conn,
 
 		BT_ERR("Wrong link type (%d)", err);
 
+		/* A reject must echo the identifier, and 0 is not a valid one */
+		if (!cmd->ident)
+			goto drop;
+
 		rej.reason = cpu_to_le16(L2CAP_REJ_NOT_UNDERSTOOD);
 		l2cap_send_cmd(conn, cmd->ident, L2CAP_COMMAND_REJ,
 			       sizeof(rej), &rej);

---
base-commit: 2892a50b803affec7150e401867f729e9ae17169
change-id: 20261206-l2cap-le-credits-ident0-8453e05871ca

Best regards,
-- 
Andrea Mastellone <artu72@gmail.com>


