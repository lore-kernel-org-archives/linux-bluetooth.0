Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508661;
	b=4UX2aUs4ObjMgROYZ0qlurg2028lfMr7dZwVcbc/+XtiSySLJeZ67EMb7QB5rLJ+2aWW
	 E70BFscDNPfvVqaG9d3eUJJy6Ov+dUW7CuFp5OL66mCqkXDMw50UtRagUc/J7g9N//9cG
	 kiW1SUVFQjEhDvJcOXIQ1g+A7rOjsHk3IjLlb0D7HpxaqiTOXvzexyNJhSMUvazolKsaM
	 GQmufdpYQ3XpLjS0isE3u38biN7aR5nYQMJ4TavTZ9s/Q3497XQ8FHACvlVxNQc1ErxpK
	 KjRIUrVL3/wJ3R3E8AjnxAY9iWnu98MHNsgtzjTiszgVJEwul6yeHgySjvWz2nbrFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508661;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=dS7tTkA3t2kWKLcq+k9x2es9ibnpbY6K/lbD/IpB62I=;
	b=mzVbNvmSqB0ibj/KLnfUVTVB3u744JdXJipVsZPKbJLoX8WVXJyePPdKsW+PCYm/sKy8
	 55uDrtiFD3zTzE3EkxSpLbde6sloBMFFgNG54nJl/mLvTAItDyfX1y73JOZtapzuvsDcX
	 x+Zf5TJ6rYt7bKd+4Ol4NJejvX3vHFoXChNDEfUmWHodi68V66w6U1jhxognVIj0ROBPk
	 3v2Zl9R+ZXzB9NqpykEeo5cuI/R9GF6+tzhl6BN0Jh5IOmEro5+lo5/6UvgvMdU3uok+y
	 bsmEgDeP4K3SsOC+tsmZg2MmjAw++bmmaP1uHmKUDo437R4otEieOoI7GzjvvPsrFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=ar5PbtJ1;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Rk3HtSx5;
	arc=none smtp.remote-ip=54.240.48.188
Received: from a48-188.smtp-out.amazonses.com (a48-188.smtp-out.amazonses.com [54.240.48.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336C2606A689
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 01:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336C2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=ar5PbtJ1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Rk3HtSx5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798508660;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=KBLDMNXg3r/6+LMhLRLfmfNblbB5JsQNyFpn1769vrU=;
	b=ar5PbtJ1vwpOOCup4vB6RQGT5SpFc870QCQdN0Ee5AjF66EyAD2RAvturA5Vd8h7
	X8KrGIn0bQ7eKKXkWD4vHNgCVThLyyPIFQDaXFRXyhx5G+0oNkj8dscet9mygt0KDFF
	9hPG65PH74pX86rjRSrHszQB9S39wZ1VG5Bq62UM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798508660;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=KBLDMNXg3r/6+LMhLRLfmfNblbB5JsQNyFpn1769vrU=;
	b=Rk3HtSx5uE/KchP7Z45gy8Js8sjJx7WLrD10Dw9jGuRL5CdnfTS+IEvlqXbIX1lZ
	+8vEnUU23hiAkk7e5skoK4oRV/QXSAvEvZNi2qhpXFgbMR3wMdxAVAo1HJJW4qkk5r5
	fD5EMhll1zQW3QTZ5723S97ez68NZptNdDLQKnek=
In-Reply-To: <20261229014256.2668139-1-bluez@jarrah.ca>
References: <20261229014256.2668139-1-bluez@jarrah.ca>
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Jarrah Bloomfield <bluez@jarrah.ca>
Subject: [PATCH BlueZ 3/3] midi: Send one MIDI event per packet
Message-ID: <010001a2bf784601-c6e0d6be-4528-49b7-b93d-e7b5274f4c1d-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 29 Dec 2026 01:44:20 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.QlEIz1dpwWdVJProZ9oteN00OC4RP4aREVQL5JIpKhreRJ8aLpWI3Q2r0qCOXrPwnNwrJBdLydH72SKd0bSoxT9BYuiPd1Nho6YZlP1oaq0yp06Uk3q7rhcZRmi2vZb2ZyeMBFd3nW/BaTkl5DaXnpLnsdL9E8ECqiylNK5jy2s=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.48.188

midi_write_cb() packs every event read in one pass into a single
packet, using running status. The Roland FP-E50 voices the first event
of such a packet and then stops voicing anything at all, so
sending a file with aplaymidi goes silent after its first note.

Flush after each event so that every packet carries one event with its
own header and timestamp. This costs more packets for dense passages
but is valid for every receiver.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/midi/midi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/profiles/midi/midi.c b/profiles/midi/midi.c
index f432ccd..632b8b2 100644
--- a/profiles/midi/midi.c
+++ b/profiles/midi/midi.c
@@ -77,6 +77,16 @@ static bool midi_write_cb(struct io *io, void *user_data)
 
 		midi_read_ev(&midi->midi_out, event, foreach_cb, midi);
 
+		/*
+		 * Send each event in a packet of its own. Some devices (e.g.
+		 * the Roland FP-E50) voice the first event of a packet that
+		 * carries several and then stop voicing anything at all.
+		 */
+		if (midi_write_has_data(&midi->midi_out)) {
+			foreach_cb(&midi->midi_out, midi);
+			midi_write_reset(&midi->midi_out);
+		}
+
 	} while (err > 0);
 
 	if (midi_write_has_data(&midi->midi_out))
-- 
2.43.0

