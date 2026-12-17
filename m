Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505594;
	b=y/Qy8TVsDN1qjBIgOg+8ePLEc8zdzekS3tqvsNLh+AdDsHAgsE1kEXKWQGehc1W6j946
	 lhMKqO2AKcdtpxYsvYha4pKMjehCTd0OMjN97ozyg+jJBkZCNcLB72PPE0K1VzwvsK3TR
	 7J4LyNXvr0XEpRChLFe+/muSpzhbXLQbqjMeP+dM+BdM1ZSsm/6ONX+OrRck+82UMfKkD
	 9YCDmwJAM6BEvwaa1OJMQU5/oaPF3px3yCmzZ9rSj4eLDH45xX95X+5ty8voI07N2J7ul
	 uSOkbKzwokaLSdhDrPUKT8i1Hw//NEOzlT2ObyJB9Yhz3sEyeATHbNibWj8WIaOvLeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xveyTigILasUHdEm5Uix9H42T/kDNh0ZqzKd4rPcf+0=;
	b=EAzAQKl6xFGBfJBeml/4pgDBstUh+rnqC4liFtTP2uSyC7aGRO6Hx0aGsS1CM7+DK/ve
	 05YKSBp0CtA8WmMm8UnhknyYKfyp8qNTfShn79T2Q5GSeqTHiHrX0cy9t904x2GS3JeNl
	 UJXUgHtlAuPN6oM1bfKrXtKubEvxVrNaSm9d0Ia9zKD1Vq+lwgpCnXp9siCx1ZF/VfUpw
	 E+PWjnhAN2uQPnN0eXOMJYWkHW3ugD5KImup0YY4DQ/YEX/usktHbTQbbs9oF0zsgVeJz
	 DsV/Ct4lmA57ScDJgJVjJ3RdpZyZewWk+GP4aJexOKYBYpXV/9bLWXhgRXMMAwNh8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=sFu8Hh5S;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B817606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B817606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=sFu8Hh5S
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso940865a12.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505593; x=1798110393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xveyTigILasUHdEm5Uix9H42T/kDNh0ZqzKd4rPcf+0=;
        b=sFu8Hh5S8DEo6bGfIMVv9HgoH2dcpS/g7E40OfopmGmsX9RZ8dSucuDqm7FzBd2f0H
         26JVD+r732iRF7EFFdLBvVerGfvVvA6dBL/tnIDxYZ2yI8EpYtpkJ2MaJ+cWrAGF9p68
         APKrMLl8RIfkeVKuTgABiZomDVDPXQ7Pmpy2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505593; x=1798110393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xveyTigILasUHdEm5Uix9H42T/kDNh0ZqzKd4rPcf+0=;
        b=Pdh5SJntMblQgsaXY278WW794tr6wwRHy+eJF6pwWJzdWC0Hl31v14XGq0NGADx8W4
         zY6AwQ0+EstB9g/WekHMh8M1vvNmCJ7khRhcgiZNl3KQ/LF78XI8Zd/RjVkREQ/7qkzP
         4M9BiwNwBFpj4ks9LZZs5P752+it5BZ7zQL4Yi+w8gWU3ZLJupnEr/3gS5MlIXMOlD8Z
         sr3NHWTiufa8mwZ0Tj1BwqOVmrl1BxOGqDNmII05Gs2zSL/o1Aw7W54PQX2zqr38aBJA
         pjO/33QcHZKfebQiILvoMbaPscXjMM0X4vVh6Q5DdLNbRZsUcYaOnrJb6VlIOuhVsKCF
         TU1w==
X-Gm-Message-State: AB4q+uEeQfqaFHiTogM3Hp8mng6Vi/5dCFAWMJEstFuOSvog3kqeGXJN
	Jrhgg+SHLloNSXBieSJLam+abAG9nMath7zou2dUTGPKFOwHZGqeLdrFAMiTGWL/XVoZRfUdnpK
	2IRGPHMs=
X-Gm-Gg: AZFdTZegQIGYkJQEIeyOW3bxCmy5WLxicVLQeZ+Jtom8hwroSOKcyUWUTP1rVq0/YN3
	d1D2HGM5J5qFr/d2TMJkzpsHou+hXayMvULyj7WbkUuBIzqTND7LikfcZLNCN6oC3aQdgqxsuXr
	X1pWTio+gog5apWQJGtm8sIfwaiQEpBP0yFaPDAG6g7Gtq7AoAAyZO9u7j/074F+nU/HXZ/WH3G
	pESZPsc+aANUJZaYiiWLgisJre6uYV9C8f9zwF1CXG4wYFnRhDGV+grD2kb65MxgWapkip8Bbsr
	AGn3ktLtDsr5MVx9K62NC8LF/Ai+XcFfWu5ZYczqpl/HmNwWbPkkq14MwCGNVTHVb/hETosk+GO
	Dnn894QqnSOUQgrG8/riboJDSSzTgNcqfV6oVqar+Weo557+irZ7XKiWri9JOSCvs+pYtyFjaz2
	Fs639YIlLl8lbuLKY06cqRnAm8RDrvuTbCeU3cYXhruqjAqMEG0msFrMpj4680ucd13G0yYmZjY
	B6y4MukGlYBBIla/xIlUfWbEusRTbJkiGWmBfskl4tnjgv3DAfDTEy1L5dHFVo3+tdoeV/oaIN3
	9+48TN4hbw7F01MivyjSMnU1YvsNCbn1PCX+Ya3H/CQPEgYYqVitUpr3ZSMFx3Jil5pYD5znp8u
	7g4SmRif1yxs3
X-Received: by 2002:a05:6402:3258:20b0:6b1:a86c:7b with SMTP id 4fb4d7f45d1cf-6cb35d3e25amr700759a12.36.1797505592624;
        Thu, 17 Dec 2026 03:06:32 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm6484394f8f.16.2026.12.17.03.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:32 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 1/3] shared/att: Add bt_att_chan_ref/unref
Date: Thu, 17 Dec 2026 12:06:26 +0100
Message-ID: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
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
Content-Transfer-Encoding: 8bit

A channel is freed as soon as it is disconnected, so its users can't
keep it until they respond to a request. Make it reference counted.
Once disconnected the channel has no bt_att, and sending on it fails as
it does already for a channel without one.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/att.c | 30 +++++++++++++++++++++++++++---
 src/shared/att.h |  3 +++
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/src/shared/att.c b/src/shared/att.c
index 10ac4a3c4..28cde6c2c 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -37,7 +37,8 @@
 struct att_send_op;
 
 struct bt_att_chan {
-	struct bt_att *att;
+	int ref_count;
+	struct bt_att *att;		/* NULL once disconnected */
 	int fd;
 	struct io *io;
 	uint8_t type;
@@ -653,6 +654,28 @@ static void disconn_handler(void *data, void *user_data)
 		disconn->callback(err, disconn->user_data);
 }
 
+struct bt_att_chan *bt_att_chan_ref(struct bt_att_chan *chan)
+{
+	if (!chan)
+		return NULL;
+
+	__sync_fetch_and_add(&chan->ref_count, 1);
+
+	return chan;
+}
+
+void bt_att_chan_unref(struct bt_att_chan *chan)
+{
+	if (!chan)
+		return;
+
+	if (__sync_sub_and_fetch(&chan->ref_count, 1))
+		return;
+
+	free(chan->buf);
+	free(chan);
+}
+
 static void bt_att_chan_free(void *data)
 {
 	struct bt_att_chan *chan = data;
@@ -670,8 +693,8 @@ static void bt_att_chan_free(void *data)
 
 	io_destroy(chan->io);
 
-	free(chan->buf);
-	free(chan);
+	chan->att = NULL;
+	bt_att_chan_unref(chan);
 }
 
 static bool disconnect_cb(struct io *io, void *user_data)
@@ -1271,6 +1294,7 @@ static struct bt_att_chan *bt_att_chan_new(int fd, uint8_t type)
 		return NULL;
 
 	chan = new0(struct bt_att_chan, 1);
+	chan->ref_count = 1;
 	chan->fd = fd;
 
 	chan->io = io_new(fd);
diff --git a/src/shared/att.h b/src/shared/att.h
index 4bee694e4..7287960e2 100644
--- a/src/shared/att.h
+++ b/src/shared/att.h
@@ -35,6 +35,9 @@ int bt_att_attach_fd(struct bt_att *att, int fd);
 
 int bt_att_get_channels(struct bt_att *att);
 
+struct bt_att_chan *bt_att_chan_ref(struct bt_att_chan *chan);
+void bt_att_chan_unref(struct bt_att_chan *chan);
+
 typedef void (*bt_att_response_func_t)(uint8_t opcode, const void *pdu,
 					uint16_t length, void *user_data);
 typedef void (*bt_att_notify_func_t)(struct bt_att_chan *chan, uint16_t mtu,

base-commit: 7ee714ce58a25b5c350294d80d34b7428ac50706
-- 
2.43.0

