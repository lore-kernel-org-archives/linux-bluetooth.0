Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736506;
	b=wLLABDUWXFRTw4edWJNsf/Cl9n0Dw0xYa70/cQ2/MmLuGFBn4WQAGMgE91aRgmIy7U3u
	 iGbzwET73sGaPbt0Dnx4NJYJAoSS3ttd9lm/+zoLVjfO5fVna8nddDFyuCiWoAoPWYmr0
	 FAsn/4PkGlKpnlm0jTRceSo08ynVvvWCFlmsVxrBGIzYiD8Xt8COXR1ELXsE8FhCzXEMa
	 D4D0v2cZKfLVWWo5m+f6XREFN9ozmtj96TTLUZ9/cv3t61DuAedCHwqB29QouMLkID6L+
	 cMzei+ZvGRfqtOmGS3m595hcxvQ3sj4ctmnwGCAeFPSPixI+eZkHJQqG52Ho/LiObsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qu4hHh6qhawkalCxCIplUfASAch41TEA9bSJn8G62Q8=;
	b=N9oLFhjfvZJzFA9T1cfkyFmd/nU0hOUh7qxMFMhHOOufuf+HJ1NG4UybhKP2AJI8qQ1Y
	 hBUVVtArGNOZ2IVXzF1RTCHo4aZM07gdKlucYHxywKWAmcSXXkt5QQ/YlvqLvuV8HU90D
	 jZy65Z6Wp4oUnlDiCP7ZJgHrpk1d7oA3RRgxT901SWAeVYC/W2GqNtm8lte0Xvc+LkYXV
	 lW1uNC0B0ocIXqPgFnD1SG/wAHc7RfVWkOAlbfC1+HlSh3b3/dMhlA8gw85T6kDDoY2g/
	 091HB8vPIxJDn4A4ml0tjKpKVuaee4MGByBLIu9LmK6APFPI72WlqSm3ceIRkqRdWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=IlQJuCVo;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CBA606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=IlQJuCVo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so31690345e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736504; x=1797341304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu4hHh6qhawkalCxCIplUfASAch41TEA9bSJn8G62Q8=;
        b=IlQJuCVoPVzoRz94CwZi912pN3o/ubaMCRdW7cMDYec/0lin7wGv8PUJurrNYTgH1S
         czdDDFgXh59gYdRMGxCcKibZsd5xAd9xJALj6wfemHP1q2/BQG0GX1QNLlieHxAsd+VR
         KwE/rvtyRHiz294GE61R9k1k6+qMhcw8258Wo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736504; x=1797341304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu4hHh6qhawkalCxCIplUfASAch41TEA9bSJn8G62Q8=;
        b=QkNbpXdyWPUAqijIAo7PCiAWavpH/K6xfBemO50qDhsrIgal+c4BJsCucnJhEMVCqk
         xebSa3FBntj11Tsq8JGbMPmnNe2WmWUU1+mbLww92pFBCwSd1nAnJLUPWOOccEcqC47D
         Kw9YZpy1lvYOlLp1kDWmTJ99ld6KCQu+TgzPdQstvLduuZ41phk+IjdYTUMCAkaIfR/w
         lVFWrhPzV/j+1cXc61GL7RNIJBrWvIXHUWDEnXABDaCRwLmKO/Y4iX21halFXkduot3h
         RgjP0azw2vhZuQdFzFxyzXjrjhUCWKOcM/p2w/u7Hzd9gCuKa8/zA/ejiWRH4JDHV0Mk
         6taA==
X-Gm-Message-State: APuU4Z80ctCYEaPX/NRHCFWnp7qeHcRzQhBEMHIGkoLmv1l27OpYKqHr
	Io46J1lR4RIQUFfPYw6e01FjcCd5HWvOHfEJYSFwhEDuasVZIltnAnnksirgauHq+rjHujqK12S
	ATJNbfo0=
X-Gm-Gg: AZFdTZcBdcih8tOLgTjpbo6VNhyQzl4gVTNZwgoVSfX3X1AdgMMyCl7sYRxH+fscIGm
	0Ddgo28GiohP2IW6yu+bsRbfKQL7dJ/7EgvKmoHF4dTvS2eFrTJOsGd3Fc+PLYgGwb/qmE3umJq
	xX1lcGLaXNo8E3zybYokBrZjucy/xIsSzMx2ocDxNKukckteoQW+pyJdCw6vAlMmg3Im+r42+n6
	JymvnMRmzPHaiHA2ymgEG4hAY7/dAfQToUbOT02dR44R0p2YZI+61cXV6TPY9fB1WlBnwYHI0U5
	aoaX18NDY804w8nW9zYTC93AyXA8tBTS+IcEXk61ujXjZD4KRxy/nZJUk+yLd2Pqd22M8gnvaYR
	n6YhBakQ4zhjes0WJWNXXcvSyr0XZpKxpBHmkIuAiiEeqzAjDH4uWG9dZBeKToVkSSHYzAiTtKf
	zCeS6ORvpk1jGlIO1fNVA3T+Mrgws0WCUOyKKtArZXHe4ZReVjeuAtL1nLrj1AGa3lnTk32iaGs
	wCtQ/Zfp50d4X+enzlC4+ZCCIqPsW4RyAE1SC67ndqZJyj3M6MczIAN3S4I2ip+sxTx8FYDczIJ
	z9YLPnZ8W6dZhYfbIXb80WNFYlaEqUi/Zx6ET4OyyE6Y0bJybGgpeJIu3vKQg1yv3A==
X-Received: by 2002:a05:600c:3145:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bbeb8cdd1amr309863755e9.13.1796736504137;
        Tue, 08 Dec 2026 05:28:24 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:23 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 1/9] tools/btgatt-client: Add BR/EDR support
Date: Tue,  8 Dec 2026 14:27:56 +0100
Message-ID: <20261208132804.1892773-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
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

Add the bredr address type: btgatt-client then connects ATT over the
BR/EDR ATT PSM, and -m sets the L2CAP MTU, which is the ATT MTU there.

  btgatt-client -t bredr -d 00:11:22:33:44:55 -m 48

Assisted-by: Claude:claude-opus-5-5
---
 tools/btgatt-client.c | 53 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 11 deletions(-)

diff --git a/tools/btgatt-client.c b/tools/btgatt-client.c
index 667b3d651..5a2f5fc09 100644
--- a/tools/btgatt-client.c
+++ b/tools/btgatt-client.c
@@ -1631,8 +1631,8 @@ static void signal_cb(int signum, void *user_data)
 	}
 }
 
-static int l2cap_le_att_connect(bdaddr_t *src, bdaddr_t *dst, uint8_t dst_type,
-									int sec)
+static int l2cap_att_connect(bdaddr_t *src, bdaddr_t *dst, uint8_t dst_type,
+							int sec, uint16_t mtu)
 {
 	int sock;
 	struct sockaddr_l2 srcaddr, dstaddr;
@@ -1644,9 +1644,10 @@ static int l2cap_le_att_connect(bdaddr_t *src, bdaddr_t *dst, uint8_t dst_type,
 		ba2str(src, srcaddr_str);
 		ba2str(dst, dstaddr_str);
 
-		printf("btgatt-client: Opening L2CAP LE connection on ATT "
-					"channel:\n\t src: %s\n\tdest: %s\n",
-					srcaddr_str, dstaddr_str);
+		printf("btgatt-client: Opening L2CAP %s connection on ATT "
+				"channel:\n\t src: %s\n\tdest: %s\n",
+				dst_type == BDADDR_BREDR ? "BR/EDR" : "LE",
+				srcaddr_str, dstaddr_str);
 	}
 
 	sock = socket(PF_BLUETOOTH, SOCK_SEQPACKET, BTPROTO_L2CAP);
@@ -1658,7 +1659,8 @@ static int l2cap_le_att_connect(bdaddr_t *src, bdaddr_t *dst, uint8_t dst_type,
 	/* Set up source address */
 	memset(&srcaddr, 0, sizeof(srcaddr));
 	srcaddr.l2_family = AF_BLUETOOTH;
-	srcaddr.l2_cid = htobs(BT_ATT_CID);
+	if (dst_type != BDADDR_BREDR)
+		srcaddr.l2_cid = htobs(BT_ATT_CID);
 	srcaddr.l2_bdaddr_type = 0;
 	bacpy(&srcaddr.l2_bdaddr, src);
 
@@ -1678,10 +1680,35 @@ static int l2cap_le_att_connect(bdaddr_t *src, bdaddr_t *dst, uint8_t dst_type,
 		return -1;
 	}
 
+	/* On BR/EDR the ATT MTU is the L2CAP MTU */
+	if (dst_type == BDADDR_BREDR && mtu) {
+		struct l2cap_options l2o;
+		socklen_t len = sizeof(l2o);
+
+		memset(&l2o, 0, sizeof(l2o));
+		if (getsockopt(sock, SOL_L2CAP, L2CAP_OPTIONS, &l2o,
+								&len) < 0) {
+			perror("Failed to get L2CAP options");
+			close(sock);
+			return -1;
+		}
+
+		l2o.imtu = mtu;
+		if (setsockopt(sock, SOL_L2CAP, L2CAP_OPTIONS, &l2o,
+								len) < 0) {
+			perror("Failed to set L2CAP MTU");
+			close(sock);
+			return -1;
+		}
+	}
+
 	/* Set up destination address */
 	memset(&dstaddr, 0, sizeof(dstaddr));
 	dstaddr.l2_family = AF_BLUETOOTH;
-	dstaddr.l2_cid = htobs(BT_ATT_CID);
+	if (dst_type == BDADDR_BREDR)
+		dstaddr.l2_psm = htobs(BT_ATT_PSM);
+	else
+		dstaddr.l2_cid = htobs(BT_ATT_CID);
 	dstaddr.l2_bdaddr_type = dst_type;
 	bacpy(&dstaddr.l2_bdaddr, dst);
 
@@ -1707,8 +1734,10 @@ static void usage(void)
 	printf("Options:\n"
 		"\t-i, --index <id>\t\tSpecify adapter index, e.g. hci0\n"
 		"\t-d, --dest <addr>\t\tSpecify the destination address\n"
-		"\t-t, --type [random|public] \tSpecify the LE address type\n"
-		"\t-m, --mtu <mtu> \t\tThe ATT MTU to use\n"
+		"\t-t, --type [random|public|bredr] \tSpecify the address "
+								"type\n"
+		"\t-m, --mtu <mtu> \t\tThe ATT MTU to use (BR/EDR: the "
+							"L2CAP MTU)\n"
 		"\t-s, --security-level <sec> \tSet security level (low|medium|"
 								"high|fips)\n"
 		"\t-v, --verbose\t\t\tEnable extra logging\n"
@@ -1783,9 +1812,11 @@ int main(int argc, char *argv[])
 				dst_type = BDADDR_LE_RANDOM;
 			else if (strcmp(optarg, "public") == 0)
 				dst_type = BDADDR_LE_PUBLIC;
+			else if (strcmp(optarg, "bredr") == 0)
+				dst_type = BDADDR_BREDR;
 			else {
 				fprintf(stderr,
-					"Allowed types: random, public\n");
+					"Allowed types: random, public, bredr\n");
 				return EXIT_FAILURE;
 			}
 			break;
@@ -1841,7 +1872,7 @@ int main(int argc, char *argv[])
 
 	mainloop_init();
 
-	fd = l2cap_le_att_connect(&src_addr, &dst_addr, dst_type, sec);
+	fd = l2cap_att_connect(&src_addr, &dst_addr, dst_type, sec, mtu);
 	if (fd < 0)
 		return EXIT_FAILURE;
 
-- 
2.43.0

