Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154801;
	b=Shor72o/Ly5RRPqGs10dlV1/V+cKDHxWxkUriN/UzyNB/uT9TuDITokH02IWUovSYWf1
	 VhRzrHegtco1sWlJqRrB1gPse4xHds3ioy8jDQOGzHU+EQFgwVwej1HXiEv5r1NnMCmM9
	 V6C1KOOzi9PviFrPh7EJqnsBiiLXLFKqkl32ObyQYWaH8s1Vv1t0xE6sWkKfYrMoFLOra
	 ojlOwONSJX08E3m3Uue/nu100iLmh8OTr2k/8q6USfjRrpBsLURJ8YLKIdHgHebTyTy9z
	 PQR1tMkiKj8wAke00vc/qoVn5HerQoRY6N876SehxxdI0bzPVQrOG9TjXyshlh/tAeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kqgK6rZAwmHcuP0t36aSEI/mX270D8emMW7RBE++eSg=;
	b=HpUSwTJQXOLMLAA4t1wFrCOHNMDjhuTXbZu/PDBA2cwn+lFRDnKLLlpvBd17n+wgcUmv
	 kGEUguYyiv9y824miX1bO2oHoU9FEoLmEKiLFBg3zVrjmpK2DGYyVqWpOL9ag8OBhKRwa
	 qGxqykVlkVYrLqir41PuHhsz3hhrSmhyK0se0IHvxqrCvsQTl6dner9cuJDf714qzsUp9
	 iw6bqpeKrLl1xI/CfkMwL8I8TfKp9OnQ5zyccjxrSh7TU2c1GibN5tBGFAhP6ylPUySGY
	 bqIpHRYgyXmoo2Zgsdn6V7ygdHBCFIrt3kGVrQl3TSDzrDV6b4zMt+IrvnnO0pfaCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=cqad3IgU;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BEC606A32C
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BEC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=cqad3IgU
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8237566f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154799; x=1796759599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqgK6rZAwmHcuP0t36aSEI/mX270D8emMW7RBE++eSg=;
        b=cqad3IgUemfn+pVPsM6D4AgesAz2VLHP/i4dALSiHuj7L/oqaB+N4hSRSot4n18AEd
         koZm74qRoqGT3TP9I4pprblnwt6M2EozcKLvnaPYNyOGti0QuLYOE6StHFZnJiPWt3Fz
         B8yF+Zvkovo3YNO2ph1hP1rSDykw9mQV+OONc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154799; x=1796759599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqgK6rZAwmHcuP0t36aSEI/mX270D8emMW7RBE++eSg=;
        b=VQBCMXyR4du8F9+MASZWaI+u7EYWBqkpOVi33h3rXFLdu3mmzkyLu2C7a8l9DOiKgg
         znkDljIvU2B3Bc8+S1CgiQ5fmO2fHudgVpIuQTCR46UKwPMYvAVgmUHLAIRW0aqdzJpN
         sPO/sjM25KMInMyR8WIuG9yuzPwBJ3bGM7bgxAFQ2NwWG2f29TKMpyLW6Tn1l0EQSVJq
         GtXs/ZnVwyABG7artFcKQ72VqaH8dCRK1tVvqLEjzOQBz8pqgoovc5AJMZtVep05Vgqe
         IqrIr3FbnsxBpupbXtsbB/XYTtCCgPPdtorXBMa98rr9jwTeNVyDYurfpxYtwVMApfjQ
         HjRw==
X-Gm-Message-State: APuU4Z94Esg3l9J8Mohw6DNpDFmBBzDkBiu4N6wdvtLBzrF/UK8OXM/w
	/FLcfYCB6Edc4oX0kW0xsLzQYKZPmM3ULe2Kw8OwFtsMSat30n+yZUv8445jEpwwfLWV98DZ5yN
	XU8XX
X-Gm-Gg: AZFdTZd1DK/PI1g8D5DkPralbEDbhZGlEaXpubwIHoR4sAbrThtCakgEg7alGlRVZf5
	O3qZJwE32uxDQ19JEG55awC33+Zvn3Mrevkh5e/DDYZ9XnfFZs9izdbj0qIAqavSfW87FshasNL
	VUDXnhFvvyPZ8Zzskuao08foyKNFwf3IuW1XATjNPGSwbUDayZAk8/MEuW6QdSJCUVslc/m06sG
	7Tweb56JlzWpgIjrYVfdT0UUuonrKdLwaxzhzl6/qarD/MGE6i+H0TQ9zoRF2OeLSpkYNiRCWiu
	IOPQaHSpILXgocqsYVNVe1/3EQnUO6IoaVNeIfuNMUGcgRzpW4Au2keirYKJRN9l/Kb95siKNAf
	AnhPu5GRk9TW+cyn4HGGHPXyamDpf5/uIgnfoDHlVzG9Xjm+YnTk00Kpp9yHD8/55uDkTmiIJyP
	1fSFWAB/PUpOJyycONylVHbqTTB6Zvm89d5bEiSuuvu1MegiWOYKnIzK1bGzLyUpTgckjH0zGJk
	rPUx0oMsJCF2gsxC0Uv4RvGGQwZfprZz58x8fGgXbLsVCaTjV/R5TpSNTduoRdKgsH9qBLIGYth
	kC7qEnW+Z++FuAikDAL2HBwZGgfeE9WFGUkbem6hntc5nV+D7WzMs4utbqRWX1cgWND0GwYxUzn
	CbeHan7WtO18=
X-Received: by 2002:a05:6000:186e:b0:487:6f2:1a4c with SMTP id ffacd0b85a97d-4abb225ebacmr75085037f8f.25.1796154799347;
        Tue, 01 Dec 2026 11:53:19 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:19 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 2/9] shared/att: Use the smaller L2CAP MTU as ATT MTU
Date: Tue,  1 Dec 2026 20:53:06 +0100
Message-ID: <20261201195313.3564498-3-simon.mikuda@streamunlimited.com>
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

