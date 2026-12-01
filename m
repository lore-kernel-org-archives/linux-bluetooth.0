Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154801;
	b=PL3ec+VFptp49jDe7srE3VBHqewXOWUde79UMWQi7fNQ99QjH3yqFRC0LtH33JMlGqX4
	 h5b9w2mi0l7zqOdIp3q5rgDx0cxhdBHHfnzn0+Pzml4AHbGTWuYafs9CRxvbD33K6cSMc
	 mUv5qpc/3CcvOWC1lGOUGYc+194854upVMcKdeTAUpxdT34hlvy28C0wvA4nXoYUX0JzX
	 Zgn1qliuUeYzm2Z4uFufCKtS4lTOl64jYODMrFmhUdrGbAet15Dbnsb5ze1Dq5JG2CJQe
	 eaBJ9Yf+hbUC53wgm/a99XyzcX6M8XhFlOX/Vm/69NGaXV/22SqR3R9hWqbFtL10hHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qu4hHh6qhawkalCxCIplUfASAch41TEA9bSJn8G62Q8=;
	b=shhlHCCduYktaNWOUGCXkbdWO+o0CuPUynilUAzQkkMMx4uzNwhbzw/E+jU97I5AC6C8
	 cb045b9AYMHMmiyfjshuzUoIs/EujOoAlWVd1Fqz/bHwhE/UzGk7oumaKbb7FdK2hOJz9
	 HLjtf+KVbgSbnUCSDd6VaRFPYbPlh4B6GhJIxT1hs38fbqSrxwNYPAEcruezZ8nZIRoK8
	 pEMsB0hAZA2TAM2BlYYgAbQsOrjThwHjlTr+9mffrms5oT5mbQIEfrx412fs7k5ED2W06
	 MWJ4FrAbVOIF1uQBRWeJElaCX77ls/LrORpAWwo5yW7Nfw2HcWc7cz212p+VOEtV0MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=rP09Mh5T;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3370606A329
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3370606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=rP09Mh5T
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5647015f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154799; x=1796759599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu4hHh6qhawkalCxCIplUfASAch41TEA9bSJn8G62Q8=;
        b=rP09Mh5Tn5jenIoNyYVhbLz3ZCjvWaxZjO3KzZf+MiSpAgkYLiP6CseWxCTUPpGLiI
         ECIbdpdZXg5eX13oLtI3A5nIbe2bA2aadyW4ndPxprTDKxWEbZ/JbCWvupIknk5whHOL
         dUeAorhpVNzrH5jatCKjaeQ3vMyAYFshGT+bE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154799; x=1796759599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu4hHh6qhawkalCxCIplUfASAch41TEA9bSJn8G62Q8=;
        b=u2+OZ5t+V3CP758ykpPqEzuJSz0R1J3bK7b/xRZEU5/2GbJdBzv6u9dONHsjnRV3ov
         3smhKvV8QVf9Ma2S/woK1F58RGZgnKkKRZ6stzk6wNPonU1wqU3UM4GW/iEND2bAJZFt
         ESTkp3rCkv1tWswzIA6KYHwhXJUiykpi6w7RS0stj5iJH18nsrp82UqHx7GanhT1SIHK
         LXFOF7TsiPbkQ/7Z7Fn6M0KOUPqH9+gzUF1W90tU8Ursm0t6SH8z0UnWHuXgnx2M4Iyy
         j/DpWdVxDLhelVziR7vocmAJcmQsph5gZqLQevEhO70Sy1cfSV0oOt5+zHdZsijxZ/a2
         PwKQ==
X-Gm-Message-State: APuU4Z9kso4/E42XW1xzrypOMg/hjufA4FK3U/Nse55+QmhZhLYnnIbD
	UzX4AndWUid+VH9yivq/C0y7OQK8erJ97EtHYbDbMO+FmYb/ocdbxHF1zhwFzO91qmmZAy0IDDn
	cAIBm
X-Gm-Gg: AZFdTZdrY2x6o7N6FNwyX94Eo5CA9hqDE7uFQlqJjo8q4CGlTNjUOiWW8L4xc9Zchq2
	QOeTxAHLPQ6i5r7O2l/PRfoWj5andXgLnUUHQ3xPEe8TJtgwun89gIur4EbWlXMHMh7b9dbOzJX
	bxnVek0Gjwz82HJJBjuKFlYv3IGWQjUGYmNfJ8e4ZMNSbH4D0PAca3KoHpZsUFaqx5c9eYvZM0O
	MHTm7TtNoDs52z4sGnSSepWVdRaS5mQYoSG2tjdyuAyNLMw/kydqGoZ4Tw/NDnJUPo0hXiA8Yig
	5PbxkIqknqTCOBemuIeFZHRTEb999PRzyD68QNl/dAXX709kobRUQe1ZODXbQnoi6ubUi6R3jc4
	9jzwlBmgMks/ka4/1mX6cD6iZRg5pDPGEX0x6ZmKXytD6YkjTP5u6QQWk6z2JP+xB1wi/Dgk6Ch
	PF3ifO6rH6Gmuc6EmXHc99fVV5Y+bfy6RZsUa1fKe+nuVHnhqPBwrx+DfMPRKDmYJR1rNyZuYVo
	PGUHCjZMBGQeJ8h5KLcHysDNZQcnUOw7GaSIbqtzt5BMI08ImNzKjvtsEAqscMoklN6KgAu4jk5
	Q2CEk98zlNCGaUNQjqA9qy9rtEo8c6civNs9dVb6E3nq8gbXI6gk6SMz0C/ZERGiA9E=
X-Received: by 2002:a05:6000:2c05:b0:48e:6651:5956 with SMTP id ffacd0b85a97d-4aa488c85eamr80849907f8f.0.1796154798793;
        Tue, 01 Dec 2026 11:53:18 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:18 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 1/9] tools/btgatt-client: Add BR/EDR support
Date: Tue,  1 Dec 2026 20:53:05 +0100
Message-ID: <20261201195313.3564498-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

