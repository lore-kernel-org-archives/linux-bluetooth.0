Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272095;
	b=mF4mhn3Z9iS9Zq/bqX+vrNd7cLPxgCzj0dxkxckWi+Jau+tF3YidplSWf+svkbHQN8dU
	 wvKLT2+d6b0+uXeyQvknq4oFiXNAtY2M645YljoBAG0Ye/QtMJQf2bZB6TgD/Kw8WtCsQ
	 u/WehbN1NObEPh9bxnWHgGNxBeoNpz7BL+d04wph3gQS3xtZhojWfKwaKE6v+UCxgB9tE
	 sEATFx8N6YaLkJWiXcVZ/yXKoW2+7XfXy9FURHgY+cPesYFxSKAtxNd8qe7iAsOl3XCM8
	 wPlhyKS1QgsIKtjcWhOJs4mog2gQ+KrbaRYVWCTBJvOtC9zpVi/TgDVN3Y15G7DlR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=dqth3rCHS1EUU8hyZo8qCNZvO2C/oK/fI1f36ZVvjTblZW/Ql1oTsvmxJMHHKTJRryKl
	 L/PUJEW+xliIDJZw79uQ6KqLM4W5O1rx1fXo3LKI2Gc4+GgL25wmc86LbUXfeLA/+eQvP
	 XYmPMDn69ssDZLyEKe8AO+3uCzUq7OVXigdSpHBLh4Kh+TLj4DrnENCC4qVEXeQ5TuznZ
	 UDI9WpCITSqjTSWrroOQdZuW8wk7QjyDiBLuDzReuv4N5Mrjr9QJTp1Hcw4qg/DifQEBJ
	 upLwXNJloUYX6/nkp4T1YArDGg50kOyj3w0Z4LxWuMeXZzOqzFciS46mWAiYSrBaSPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHmDagrq;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D0D606A324
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D0D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHmDagrq
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f0389a4086so2121840e0c.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272094; x=1797876894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=JHmDagrqzKKUFJeNQnL3K1iWjSL3FCiTrb3/C/dnoik8pSOq90JwPgrnYxW76xMMxF
         6G8H5HdLXOKw2A5IUGl3ttwQRLLxjAQ12N7YkKIuWfQ9sBq+FqpffXyYl115Of2F/4F2
         BWh9nV04wRNydhEIiR8cz/DqArKvRJonytLalqefVtT4rEo9/ewpOOx80ly0G6ccwrRv
         gJcxuUPlPK6STi+Kg30GEEkiDe2Sp/Tve1dpFt4wRNXW9UXWJFe5z982yOl8ho5lQpCq
         w59vdWXXCRgTfFI0f3Zh+yZTK9HszS6x1cGPQLDUvKjmrRXvbMapvCa+nX7Znev7RBwp
         y75g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272094; x=1797876894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=sgFyR7b5LqWhsj52jJSm5OSRHagGGaOsi569KpZgKguKSd+BVsrbvrA/NBMgNCXmrW
         p+4posrqhqw3Ti+/R8XT28XAK00DFfptTEmIFi+e05J57L0WgbJgtzYk2F7xPu7rdAKW
         oV1WJFKdnoL8T9MOnj1RIpC91EzNYRNgAof/PF++rLgNy6FL63SzvL643PPLc4p4Ixe0
         qh7oXFsRb6LPgTROLDGEYoH3OCCr1Tefp9L+8L2u2TgA7Pyob9SyfcRYoCYpZ1EZMDsa
         g10X7yEQTrkkY3maQcqd2tADFGbedtRgbIskwjN7mHPk/BpEq0KednnnnCj0x8wld64k
         MaEw==
X-Gm-Message-State: AB4q+uGKDWf2Jzq0m+2d8xgGuzf8yzuOmX/jMQtbxzLQprwwuFwODvKM
	eIVSMB0N0pPo5wVjdCFi80G3gYreiZQbdaPxNxUHr+IuYyDWN814c+BaG5OpuFRQ
X-Gm-Gg: AZFdTZeQeAOaGf7J1r4TSbfAR7lwksrEvdxyreh+xhOgRhFoDYf4zdRsrxPPe4jLvV9
	HgCfZWzsgP9W2s5qNSPr5UywC0+DrERFLSuNrUbhHbxt9yU3eCPHkf44vz3kwU/aAi8/ZxhAhO4
	zoPCMMSeMvShzfeS7eNofS72c/pZ2w0C9wZI4GFQfczN4apFmg7hRuIiUc/z+b3O4ZjiM1D+CXV
	3kg0l9mhNo+wx89+Mwf8X8BxIi8ovoqZj5sV8r4ezV1p6AYJYgP+KweFQF1Z3B4U2vxiCjpR4I5
	8gdxwT01Y8LAc1PkTUFiK9KHhvoMmTL8ANL66XuAuW/Bt6WifaZKSstICHJ1rsL60A8Vyll83Mc
	oD13IE1wb6sHFvwHWU/F1RxM0gAV9Kmq5rKvFyETTA2DWkilQae5DEPg38XD+oshhzQ8N06jZf1
	TNFlreGg3TVTOuK32OUKoY7iH5PJRzkDtZbkaC+ENeVnAHLXZ1usr0xpYqzvx/0WEhFDWfymJWh
	3u1S1/sfO4U59AyxCOqeITzh15vdHGhAonWt2T6155lOScYxOIKSkm+dU2IpewtT2N+rd227O23
	/BxvX15jGzzqMUqZJ+ijpLmKH3FwQWFGSzGc/aPF7L0FmuEwZdXrF54tJJaQ2AFVR5/aqvIY4W6
	JOUYFq24OZ1it90fsyNxP8D2X+kflVXxu71zPEbT41nmMxuYZfyYlpDY3
X-Received: by 2002:a05:6122:3120:b0:5f0:4f60:fe72 with SMTP id 71dfb90a1353d-5f17eab5f2emr4298633e0c.9.1797272094238;
        Mon, 14 Dec 2026 10:14:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df5502esm2062276e0c.11.2026.12.14.10.14.53
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:14:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v13 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Mon, 14 Dec 2026 13:14:41 -0500
Message-ID: <20261214181442.1117052-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214181442.1117052-1-luiz.dentz@gmail.com>
References: <20261214181442.1117052-1-luiz.dentz@gmail.com>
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

When a BIS of a synchronized BIG is accepted, iso_conn_ready() copies the
QoS of the listening socket over the one of the hci_conn, discarding the
receive parameters set from the LE BIG Sync Established event. The socket
then reports the SDU the listener was configured with, or 0, rather than
the Max_PDU of the BIS, e.g. 0 instead of 120 for a 48_4_2 broadcast, so
userspace sizes its reads wrongly.

Keep the receive QoS of the BIS once synchronized to the BIG.

Fixes: 0a766a0affb5 ("Bluetooth: ISO: Fix getpeername not returning sockaddr_iso_bc fields")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/iso.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1ce321c9afa7 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2605,7 +2605,16 @@ static void iso_conn_ready(struct iso_conn *conn)
 		}
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
+			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
+
+			/* Keep the parameters of the BIS reported by the
+			 * controller once synchronized to the BIG.
+			 */
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+				iso_pi(sk)->qos.bcast.in = in;
+
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
 			iso_pi(sk)->bc_num_bis = iso_pi(parent)->bc_num_bis;
-- 
2.56.1

