Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731021;
	b=FkE5tauDO6np8ijgPotD81HFk4Sneqb0ZBTf1TpK378NZCDeNxXh89+E/HP1bZUhyM0B
	 EKEcWMfPZAbwG6qFu33IAC/g+u32pfYzux/rPZCkYz/+FFLvmPCeqddJmVDOWkQ98RmtZ
	 Z6w39XHJMy/hy2cpE4Lp6MacVRHL1gU9U+JzxWBhnO9Wtod528mSpAI/WHvDGLX815uh+
	 idhkjfCI61+N7bTq4XfyHBrxfdPLeND1+ak9OFpzgj5Dq5XIZQmKNbdELUb5PBdhrX7ZO
	 VQaj0RnsDIs7RlJedZX/zP6g8SLvBsJNFngW0N43yxNLgy9pYCUJjJB9EKfBqkxdJwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VAvZTcfY8No2xZz/VjzC7rsIaUsBKSqwbakTEZld4kw=;
	b=T+iIBw+nuz2fCm6RYTEU2TkXgUNFeeKttMJ1euNJm00NaZ3HKnRMZfS7dmajzFtJY6Sx
	 2WKX82fbzPC+LM40eNiqeRPto6i6M2+Kv/FLX2MwVP9dWkct5GykGjvv6GjcJDmV8o0w8
	 v2yLjEh9hfgmYRuPyU13t+HFk/8PTY6FfOjCf9HMVVyn88WL+R08tKRzgPODPGhdQDYJZ
	 BraWm4W/KP82Ep62MM5do/QsJKGLLc9rAAMdo/4UK793D0rDAS+bp8V5I8AUoxBJ5NQb7
	 JbGOOHppoAQU7z1O2DxUGQ2nCUatNBWq95oPhvDpqaEV7svjisDg28dIbeHwJP+gf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwUEQqoO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117A4606A32F;
	Tue,  8 Dec 2026 11:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwUEQqoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9C41F00A04;
	Tue,  8 Dec 2026 11:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731020;
	bh=VAvZTcfY8No2xZz/VjzC7rsIaUsBKSqwbakTEZld4kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fwUEQqoOn1kfWcnTCkV8f6WR2TGZAnWAefzSjN7B5zo4LuZ/hJECZczLcfyEaZCbX
	 tjFckt7oQ5WmuJzKjK+JHugA0bIl155wR12O2OEpdxdnNWy2LYTc6KFNWHS3YHI5YJ
	 IbO4zKxvzCHlsPZZjAoi09+Dzfm1P5V7Oa8lXwIW3uTfRX3uLHqnSTo4mo7bg9G1bK
	 fx9qXLap/Z1OKi9SZaS2rZ9q+Kb4riWzHEIgLrTEM0wUQ6zHeUXp8R4FqWhyr9AnLn
	 unQQtkEXBNtn5CbkYpnW21W0J2c71HFPIoxLvibPdkQrXWMxM1JD8J1J7F7CHjgUK7
	 bM1JXHI0yUxhw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/8] Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
Date: Tue,  8 Dec 2026 11:55:53 +0000
Message-ID: <20261208115641.3436920-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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

setup_header() calls ipv6_hdr(skb) and copies hdr->daddr without
verifying that the network header offset is valid or that a full IPv6
header is present in linear skb data.  Short or non-linear packets from
packet sockets can therefore trigger an out-of-bounds read.

Validate skb_network_offset(skb) and ensure the IPv6 header is linear
with pskb_may_pull() before reading ipv6_hdr(skb).

Fixes: 55441070ca1c ("Bluetooth: 6lowpan: Fix memory corruption of ipv6 destination address")
Closes: https://sashiko.dev/#/bug/linux-990f9bef-2c9b-4d8a-b434-06f1e07a5b6c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 net/bluetooth/6lowpan.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 862c0f7f3105..dce0ce724306 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -405,6 +405,10 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 	u8 *daddr;
 	int err, status = 0;
 
+	if (skb_network_offset(skb) < 0 ||
+	    !pskb_may_pull(skb, skb_network_offset(skb) + sizeof(*hdr)))
+		return -EINVAL;
+
 	hdr = ipv6_hdr(skb);
 
 	dev = lowpan_btle_dev(netdev);
-- 
2.56.1.987.g2ec0ab4260-goog

