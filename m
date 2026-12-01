Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138405;
	b=5RNLylm2eUCbd/kNdvEMRlJa5k/jqHHoY5BBEjaLSybafDMK+W4YsCLgvlpB5OMP/kbW
	 IJP4APx+tvDyD+ngaTxbF0at+P0SvStJW6gMzLXnJVIky/1fu6oIPJo3+4swa+NVp/uTH
	 gtuRcjlfX5yDdRKhp0P9KCFsC2H3iBTrR8EP0H+UlGPiaQWf//G4DueI+HaFtQ9jXnosS
	 8DGeQG4yabySvn48LsUoGV5EkSd/xaDKinUQHufhc1D3VAr7FV1OGRES+1HCWB+SWlcVj
	 Gj8lzq/OaE1tqlN4GpPdijohC/2pFQpOEWy5fFTfZR6YeL3DeGWMzszR9dWhUyYbBAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NlzVnQyh419ab+jg7k1goZ6NULQkwaEhLSOTLVat9o8=;
	b=BPpRGhG7Yczy/o+EEd2mcq2CwwWYzrbLJKkmAryhbfOCRykEWhpCWTLneSaSN5ZpGfHz
	 jbyG8PARqOh55wn8E8j+UyncCFmu0Ax7E1sZmwJ3AfrKKodb94Vmq2O6qIbCca42L8FcA
	 lpEd/i1m7Cj1wYf7Z9YIcElVUk3v5YLBMGvljrTwrx0GLxkGHGSvEsRk/V6FO3qAVXuQZ
	 TLHBMP37WuMIjLTXS9Njmj/q/U/ZVZ4PST/cUCQLsT58ToGJO7C+drVC77jmCAJeE9aGa
	 sW0O1MRzkC6kOc3UDe/rrXwjcwHcSmE40bVnTi4r4PpDrYv+JKMVb9dF9k4hK3rHd2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5Q22Pcg;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF54606A33B
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF54606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5Q22Pcg
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc013095d4so4825235137.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138404; x=1796743204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NlzVnQyh419ab+jg7k1goZ6NULQkwaEhLSOTLVat9o8=;
        b=a5Q22PcgGhCAeVBV8AxYbP9XW+DdyQf+BSDNp9jfhZfWM3z6bg+vxXJC3LlmuhRXow
         4ft8M5Rtv1ca2sgzI+C1MZKdU+vf63fuU9fRjnBefnJf9YgZIB0QqUTyAJf6qeZq3mOf
         I2esGux8rkFrJJktS5Xkt6gnhwMowonVROBr8rqaIY3mDQoLekdrF1fiu0eogz2fs6Oy
         +I0+TcYKvj2kzOASxValWU/+Cn+2EmTa3Rj7YSfBkfjDQAhhU3wX+borMoh2TcbHNbuA
         mfhLclnxDjbHClCHWIiWOWu9S6SFtYpFQknj8eVLzBku9iAullSWlmGaTHaNxQ2ZZ0Cz
         g73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138404; x=1796743204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NlzVnQyh419ab+jg7k1goZ6NULQkwaEhLSOTLVat9o8=;
        b=o25dTrtS0otoRDuZszc9epK/EEJCuFhzguHZoHNLgwq7EmwNUVT2WSAC94yQOdOZJz
         laeuBNM4bY+eB/OIaNcB06xO6PVRZBtzpgJLOBD1c0RknOwAO2t+W0Swdj7btifCtIe0
         3eVyd7ojZdjVmsDnJi6brvCPW3LRlc0JniX8E1aUOlsq2D/dsokzLOe34HJLiS8UmOci
         1RVPkMtMZCeqFdCgxFiG0DxRlwFbxfq6mqajabo7Eyu61SWX5Heilnux5JHmhUwdUcF3
         4a+UkeOFTLuVyBVQTncj0Te7WxXAt3m/VS8ul2vvnzyY4qnrslPDB5LLy17k4SKaSh4k
         p6qQ==
X-Gm-Message-State: APuU4Z8wuEclYAAy9C6gnYbF28Db1yqfacrBmhnKsyOrLYNTdSrQqIXa
	pO+mjY8BopeS8EEKH6/Ga24fQ+b1VoZzPjmUVrpBOizSq0Y41nBc4eXcxax6JxOfNhM=
X-Gm-Gg: AZFdTZdSPrnv015TFg+eLAxFfDU289QZ9bun/DXYU+Xcwqb+/ZFyAyl2y+WWXngL9m/
	6GuRmXy09YULmcRM9hvaQjICmPVhKAjjD5bMgkb7ZVtuadM9hQJu48tQ9iGO/KBd7TA4Uk6FA/C
	z/ga8qZBsB3OW1WNro035hAFNyr/O81X0QvBf1MqICVXKthSVk9BvutDszyzsjgMq+3Ft51ZuhD
	B7NcAS/3qC9C6xvJVlmG8qQokjbkeDVeGrZBLkwO0SGvp5Fn2h1ryaeAx6htRskQNvBJitgkPZJ
	c/zivj2bFPguM/+lCBs5yZAcNqTWupZcvS/l6Lr0ymK2STzGB3Q0pGEmIcqcbVErd99pfrtUK1T
	YzdEiZhbYU45bwfs1td2jH2n48vgAMFqbGlPB1sh79jmavFwRu9RFysKhmikj6w/p4d+UwSIrwc
	uJYf0N1lScqldFpWR6/Ap5Pr8wYjKB9WpD8j+Hh8dFnDbw8iKLOPJGzbJd8WfOBSF4+pwtQliuv
	0Gad+mR9hmxyJ9vT9mtMBzi19MIOIgwg4zv5CD8aq6O9N9VQ2vo/5Q/eniIeUzVc0lcwxsMalFe
	W0RPEDrgYvS5A8D/9ZbeFplCf/yPW6JTzZ4QCVrnc3oTr1GMT3ZNDWZqwoO3i0Gii2vowOrMk32
	XDrB7/nLFtelVvomD4FlS8r4FvKVUSywLaugZakafFWAaVpy41DpYOXsrpF4PHT5LzgruyZS7J/
	tDsA4=
X-Received: by 2002:a67:e00c:0:10b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7d936c737bfmr793516137.23.1796138404105;
        Tue, 01 Dec 2026 07:20:04 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7b12eb7sm38796000137.0.2026.12.01.07.20.03
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:03 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 4/6] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
Date: Tue,  1 Dec 2026 10:19:56 -0500
Message-ID: <20261201151958.1111284-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201151958.1111284-1-luiz.dentz@gmail.com>
References: <20261201151958.1111284-1-luiz.dentz@gmail.com>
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

When a socket without an owner is closed while its channel is still
around, l2cap_sock_kill() doesn't kill it since it is not flagged
SOCK_ZAPPED yet, which only chan->ops->teardown() does. This happens
with deferred Enhanced Credit Based channels refused while other
channels of the same request are still waiting to be authorized, either
by userspace releasing the socket or, for the ones never accepted, by
the listener being closed.

The channels that are deleted by something else afterwards, like
l2cap_ecred_rsp_defer() does once it sends the response that includes
them, don't call chan->ops->close() either, so nobody kills the
orphaned socket anymore and it is leaked along with the references it
holds.

Fix this by calling l2cap_sock_kill() from l2cap_sock_teardown_cb()
once the socket is flagged SOCK_ZAPPED, which only kills it if it has
no owner. The ones closing the channel afterwards do nothing since the
socket is no longer linked to it.

Fixes: 9aa9d9473f15 ("Bluetooth: L2CAP: Fix responding with wrong PDU type")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_sock.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index c1603495aab3..9fc4f93f16a5 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1802,6 +1802,16 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
 	/* Only zap after cleanup to avoid use after free race */
 	sock_set_flag(sk, SOCK_ZAPPED);
 
+	/* A socket without an owner, either because it was released while the
+	 * channel was still around or because it was never accepted, can't be
+	 * killed before it is zapped, and nobody else will once the channel is
+	 * deleted by something else, e.g. the response of a request that
+	 * included it, so do it now. l2cap_sock_kill() does nothing if the
+	 * socket still has an owner, and the ones that close the channel
+	 * afterwards do nothing either since the socket is no longer linked
+	 * to it.
+	 */
+	l2cap_sock_kill(sk);
 }
 
 static void l2cap_sock_state_change_cb(struct l2cap_chan *chan, int state,
-- 
2.56.0

