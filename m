Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736506;
	b=SuO1fh9L57xFp7GDgfvlvxuE3aAuZzvSfu7kLmUhxoPRu47QAsDuYPiRpdFtflFpC8tD
	 dDJ5BWyKVA6z0rLYokwKs53+Xc0UR8BAgF2/mLpEwYOoUFjEo7q9Fxgt7lJ1fAzMuArbQ
	 NsV668RL/s62ivNyOVCYiitfJ+NI8YzHMJ1bQbdMRd1YFzhonsZwD2ifTVwDZU5m0r0ot
	 88+5rSPwaCXaAVMvvW5thsasv3xC52TpaMb2nWGBprhJnWX+++mzAsNE/7Qtr1ddJZIb/
	 zKOeXKG8tfVfiVRhqWG1LD8Pxcsu2jVlSWSfSgMatmb/FRfS7tE3usfYY/qqeI6ij6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kqgK6rZAwmHcuP0t36aSEI/mX270D8emMW7RBE++eSg=;
	b=wor8mXETX5G/K47Fm0skvSYraWgUErst+2ryE8mNHS3vjvi5bW5YSt40l0ypJYwOxncA
	 JBvNOCi9TsDBPmNJAzHuPyeJd2AVQGCR7YmN2s6FeJoZZYRVKOgQBtVYFp/DeLJwP+qgl
	 pUkAOKCydJoIMyheR8R8u+CxMbsFwpNXjFNW1fWP8OPUnY/7bNfFtL7oOfrfZh/eEW7Pb
	 2qMKsybp+mUBXwDZKTwggudJEt972I1v9pfQE9jGCIP6q1sLGTx6cw2/VkaIWqZcUDmoj
	 NIZ+uLDaq+XsCdKfDrmMJaAOaEHItVGmix/QY0eHa+6TvJQFa+s5q+rl+s4fuS+Gttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=yk4hhVUW;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45384606A333
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45384606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=yk4hhVUW
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso46011485e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736505; x=1797341305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqgK6rZAwmHcuP0t36aSEI/mX270D8emMW7RBE++eSg=;
        b=yk4hhVUWmJdtRqc1t1Ewemk423p3k+Sfi6SVWlyTtB7OPnArNqaqs1KtS2NqVPIJyn
         71d4mYh02G/IAPYEccjcnlbHJydzYc88D6/2cwqOYXpgtTQSrcdVWGBJTI3fEvebcqIR
         UxwJSlUHkGn2zlwM0DcyEzAga30zHV1s1/PUI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736505; x=1797341305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqgK6rZAwmHcuP0t36aSEI/mX270D8emMW7RBE++eSg=;
        b=pmkhwcBU2A78bQlQi5XWHOMK00t2kacoFPzW87uOGi9AhvPXGkDlfN9bsT5Zcr9VUy
         neuq7HkKd3eiRwnFoj2fXSU/Br9q1PoRbplk5/Jd9XGbXDmxwCc5dhVnzcTLUf3ertSw
         fjzM+FGn6nJCdLwTLUchP3Ea73oBC1MjrlMsh9bFTFJWlNmwDs4Uwl6MIvc0U8E9HY60
         2YuKXQFGYw0zOk43aTQscyrxE0d+d6JDyfzjCHM6HjX1P4FqB6PIlvaDRd0gMQyOVckY
         mDlBQKYawgZXEmcqwlpwEO+4yxpH2V4ZUAYU4hpxG5NwH1Lbg0vPLafs4yAdvSHJdbqD
         e0Fw==
X-Gm-Message-State: APuU4Z9L0l3VsJDxyHgva4X2K9EPJfzYJWAhgXA37RB8EkNFD1zjX8BP
	DHY9my7grxLpQMOshOI+CVKiI1svaxvpDhJDT3G0HIRr0gYweT1gtaa3b6/9eCk0rZJrildT1rG
	XXGtMEq0=
X-Gm-Gg: AZFdTZflneoUit2tGirDVfrdVsvZG79m2ILPX2EOdODcendhwx62T7Qtm3NYg98qGow
	i/Lpds7Yt6t4IlxWsfvK7svtGfOUU11Xu76uxjODKeJ1C6syUPHhzSV544rCEvJsadL58quXMTi
	JC8JBReab7qKIoKZ26SREpF3CgSSelm1VlANVCgwkt0Xj1bx6PKoDV+F+vX8NR9rBZPWkxvNaiN
	p277a1Jhdp8mxo8oSOfcejW5MXRgzTt4bNG+ar7fgc5mx1SsumVOC/epW3fVhHvBhm0dRhP6DyH
	pSP/qDwkrEIImLwDJWz68Z18GajnVN0a5h1JlvWTFbJFMYUeP2zGuJBOMyGcoofZNeXtFavPHlq
	jW0GdI1rStEG6uup9378ES+YCTBDYCh2hmQDucGg7JiGaL/uw/fhOyMZrk4tRhm+xOORl+fAdq2
	b7EyWwCWGy+ThESDWEg8J0kGABsqXyiB5YlylHlo9//xuBZ7QyiaUU7KsFsPRFOMNYcAHshQWU2
	1ut29YPm8cpqx8HiregmttJvza5Bbmr7UvwXpSCOUIQi9XGj+qxzrrgZ/kU/fGTSQam+yhFmGye
	27m3gaYLErM/9wqgTxrI1NIMoiRd/Oh8ouTYrDB0qOkze4wtyUOaLROfhjDyxK9ug244TfsOD/1
	Crp9m8A/9kn4=
X-Received: by 2002:a05:600c:354f:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bbeb8de25dmr289138775e9.34.1796736504619;
        Tue, 08 Dec 2026 05:28:24 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:24 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 2/9] shared/att: Use the smaller L2CAP MTU as ATT MTU
Date: Tue,  8 Dec 2026 14:27:57 +0100
Message-ID: <20261208132804.1892773-3-simon.mikuda@streamunlimited.com>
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

On an L2CAP channel with a dynamic CID (BR/EDR, EATT) bt_att uses the
outgoing MTU as ATT_MTU and reads into a buffer of that size. The
ATT_MTU is the smaller of the two MTUs of the channel (Core Vol 3,
Part G, 5.1.1 for BR/EDR and 5.3.1 for EATT), and a PDU the remote
sends up to our incoming MTU is cut short.

Use the smaller MTU as ATT_MTU, and read up to the incoming MTU.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/att.c | 43 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/src/shared/att.c b/src/shared/att.c
index 366ee83d8..45ae9698e 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -53,6 +53,7 @@ struct bt_att_chan {
 	bool in_req;			/* There's a pending incoming request */
 
 	uint8_t *buf;
+	uint16_t buf_len;
 	uint16_t mtu;
 };
 
@@ -1104,7 +1105,7 @@ static bool can_read_data(struct io *io, void *user_data)
 	uint8_t *pdu;
 	ssize_t bytes_read;
 
-	bytes_read = read(chan->fd, chan->buf, chan->mtu);
+	bytes_read = read(chan->fd, chan->buf, chan->buf_len);
 	if (bytes_read < 0)
 		return false;
 
@@ -1237,6 +1238,21 @@ static uint16_t io_get_mtu(int fd)
 	return 0;
 }
 
+static uint16_t io_get_imtu(int fd)
+{
+	socklen_t len;
+	struct l2cap_options l2o;
+
+	len = sizeof(l2o);
+	if (!getsockopt(fd, SOL_L2CAP, L2CAP_OPTIONS, &l2o, &len))
+		return l2o.imtu;
+
+	if (!getsockopt(fd, SOL_BLUETOOTH, BT_RCVMTU, &l2o.imtu, &len))
+		return l2o.imtu;
+
+	return 0;
+}
+
 static uint8_t io_get_type(int fd)
 {
 	struct sockaddr_l2 src;
@@ -1259,6 +1275,7 @@ static uint8_t io_get_type(int fd)
 static struct bt_att_chan *bt_att_chan_new(int fd, uint8_t type)
 {
 	struct bt_att_chan *chan;
+	uint16_t imtu;
 
 	if (fd < 0)
 		return NULL;
@@ -1283,15 +1300,24 @@ static struct bt_att_chan *bt_att_chan_new(int fd, uint8_t type)
 		/* fall through */
 	case BT_ATT_LE:
 		chan->mtu = BT_ATT_DEFAULT_LE_MTU;
+		chan->buf_len = chan->mtu;
 		break;
 	default:
+		/* The ATT_MTU of an L2CAP channel is the smaller of its two
+		 * MTUs (Core Vol 3, Part G, 5.1.1 and 5.3.1). Read up to the
+		 * incoming one, as L2CAP lets the remote send that much.
+		 */
 		chan->mtu = io_get_mtu(chan->fd);
+		imtu = io_get_imtu(chan->fd);
+		if (imtu)
+			chan->mtu = MIN(chan->mtu, imtu);
+		chan->buf_len = MAX(chan->mtu, imtu);
 	}
 
 	if (chan->mtu < BT_ATT_DEFAULT_LE_MTU)
 		goto fail;
 
-	chan->buf = malloc(chan->mtu);
+	chan->buf = malloc(chan->buf_len);
 	if (!chan->buf)
 		goto fail;
 
@@ -1487,14 +1513,17 @@ bool bt_att_set_mtu(struct bt_att *att, uint16_t mtu)
 	if (!chan)
 		return -ENOTCONN;
 
-	buf = malloc(mtu);
-	if (!buf)
-		return false;
+	if (mtu > chan->buf_len) {
+		buf = malloc(mtu);
+		if (!buf)
+			return false;
 
-	free(chan->buf);
+		free(chan->buf);
+		chan->buf = buf;
+		chan->buf_len = mtu;
+	}
 
 	chan->mtu = mtu;
-	chan->buf = buf;
 
 	if (chan->mtu > att->mtu) {
 		att->mtu = chan->mtu;
-- 
2.43.0

