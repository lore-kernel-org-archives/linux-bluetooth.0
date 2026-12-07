Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658573;
	b=MIX17g1doa4cPMWB8iFtH4F2kdAIaCtb7j56Xw0r6bELasH8zHdmYRiOrdxAGNj19Zm1
	 m8h++W5wsQqoR0ZAUGw8zDZP9sdvAWNNIvz0gQqiMwRFSMZtgZjJLR+OSxqZq9g+m+Udz
	 1AcuKm+BZYYZt45cDhUDsjOpwxV4+QMzsXzWjKpoY+dspy9KY4bFNED5yn+Ja/DARzR+w
	 sH6TkE5qoCjTaTOrSwsfKrglb8HU96eKBQBfz91NOnaqDBoDUvwMoUhBk+H1X2D0yQUU0
	 bhFqT9NpC1m0HAg3BljrDuneRZ7GAE3y5LC2nD1oIbTVhP67V0OM4sIC441XA+U9syg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UbMkQSZAZtB01XWHXXOjBv4CqYHDQFT4puVQLF6SZtw=;
	b=fW7NaNS53FOH3bYYGxEXUKHKQAb6r2vQCdoofeZL/dV0lB7lbAN7oOzSGh0PngJGolrL
	 K2DO5V1xot3Iq2cbrl71OybheiH6jo+l8sv9Av43AHh3dcTRQ6zxkdT2D2P8bFztmM1Ny
	 Oo1ufFEArZ9ah2WmDjLS22erZzb/DxSY+bx9jDN/BMqa+cUhp/b0cCJ1C0glHKXrlCaBb
	 0JliN4HK6zB66Skk+zlfonnpWq3BUPkXHCCo249iN0VG914J3nyFaxylHBv54z2LtoUt3
	 gjIoC47/pz+0feVQrPBnqgFYwwc5Xfi2HRhSWsVa9yn8C/ulyLqjzDzI2nLuLXbajTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpJwdUHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED1C606A337;
	Mon,  7 Dec 2026 15:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpJwdUHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6601F00A12;
	Mon,  7 Dec 2026 15:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658573;
	bh=UbMkQSZAZtB01XWHXXOjBv4CqYHDQFT4puVQLF6SZtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jpJwdUHyl+rAZSXdmjlWFVAt5IRRojeQuLviRufhd5HO3BqhtX4lcvSYwAyVLh3mh
	 528z8SoDyLAu2PxlCPyPSd01r14j/1OIgROi3SIAkXqVzHao/nScQ3sBtAl+7YoQCm
	 Abb4k8H0SdB/hd+WxXtpYwFdc3Px2foHvfiaPpb5K2rs1deVs01tgvTJ4mtj3WWvd2
	 2QK/N4CXZEQgCquK4glzKea7GmrS8g98llxYjYOnypM22nLjaArxflGnyLtElkBpoE
	 VjKCmuj2xBG6hNKKXsnKPKOedbEL3EiHSe4Bkq8xTPdl1UI9rOSoulycA1pfct4Ns5
	 swO3HRTcVR+ig==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
Date: Mon,  7 Dec 2026 15:48:23 +0000
Message-ID: <20261207154915.2417-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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
 net/bluetooth/6lowpan.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 978ce7068c2d..dd9283e97e8c 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -392,6 +392,10 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 	u8 *daddr;
 	int err, status = 0;
 
+	if (skb_network_offset(skb) < 0 ||
+	    !pskb_may_pull(skb, skb_network_offset(skb) + sizeof(*hdr)))
+		return -EINVAL;
+
 	hdr = ipv6_hdr(skb);
 
 	dev = lowpan_btle_dev(netdev);
-- 
2.56.1.915.g69d5ec7298-goog

