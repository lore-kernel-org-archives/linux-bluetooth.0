Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330793;
	b=3xTRUlqEG1NYwoQmV2SsSCcKpv4Vd07C0i0DuE4Mxjxc5m4RC5R/+m5n1VJNgsdM9dMq
	 3XEuRx3ZzGdL6uaP6WuLPROI7PH7dgs6QySMYMva7ntPQqKhyxlaQmJayW0bXnWSmFNpG
	 etCn8jM1EH9bWRP5oEcX8B4fz0aN4jsqAyMOsEpQtyfJwsGr0Thh0FZfkDufAo0feQVnR
	 Xs34IlLUz3jf9KUxv9SCRP6G0M/1q4+fKAkL+xaP8CdC/P3RZ/nhXywXDIhMRmAY9+ZDF
	 rpp3I/2NlPruwDni7QNiOmlgJrZ1T3bfqWdTA94qg34r8YCjJPmlSyLd4NlNRLwNaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyrsHzxqLcqvg+JYk/R6Nl605/nMpwhiWBNqEPb8b4s=;
	b=RbnEV5WZp9Gte95c0jhf/kuup3NK5SbOC2N9zeZl60VMUHsdGK8Byv040WEsNDbtIHDL
	 ZgbgLc3GiASZpnMNFNgZYq1LGWR2jsQ0gZgPbN+UVt8ZNVGDJzuvuLmQXgEHdsj/e8Sp3
	 WCEOkTemWTYZmJ9g4In8U9bSuIbBkGIAygsTcaCUmvWQdvsELHwtTQypKcy05Z1i1YtDE
	 I87rygjHGhDXo8Mayp4GwWZusK5YoLMgMJaMLIIxUYNo7BTW+JYbx8YyqUSXOf2ZwcuAS
	 APey0R2XLWu2R0n7luCPc5DjsNpKm2uKad+N1ZHQCQO4JVPAQPnQvkntfWbeSfpg5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWhzAdjK;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB206606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 20:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB206606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWhzAdjK
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so113407137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796330792; x=1796935592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FyrsHzxqLcqvg+JYk/R6Nl605/nMpwhiWBNqEPb8b4s=;
        b=rWhzAdjKmuNbXdIR75XkWLG+gphnYKT2//Hq8rUcVSzm3pVPodPyPR20WTugly8mgN
         3kBb/3PWHmygJRRvHEEMDmZU906AZpEW3XTo9rP0S8P+pHrRDcNfkIxq4iDGN+pHiRhW
         dZprRAPdQQbd5wmhZl+pPvs9ndk7Q+jUgH4JJpa7oixqIbE/ADhL5N9J1fXjO5TnhfuS
         3FLN6tge1phC3585iXgR8NQp96fqj5O5KagQEeJ86plNvQWH8bqvetENnGXDQFqJECkp
         PwVCB049tztWY1N90FHHP/OduQhA/Ua2t4zOVO9Gso6R+9JVkrs4C8ihZy6GoiV21Jxa
         eb/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330792; x=1796935592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FyrsHzxqLcqvg+JYk/R6Nl605/nMpwhiWBNqEPb8b4s=;
        b=qrSEgnhvyTxzLsRB7gbeNjqzAUALWNG287W1WZ4teWgt6FCzTxq+e0eEBbjZ9fGKih
         GzPkGbuP4Zoom5DnL6kjbOZADscI+dyhKNKXbpJcZwHqTVjEuAI8c6LaYglf+zEa8ELI
         MmsJSQnjq2Z+xGPhwDWXR6nFeNw3ccFi7ugDra7fBs9vRDuoVE29yqB3Ztav1TvXa4Bt
         82S8m8bRB9DLmAgJovM2J+pBTnLSLk/PfitlcA39iIlmNJIPDJRwljQ1iNS39nAveTKc
         +eeUxsCHoDFYNHK5epd3DTqfPZuDABQAgBEEZcbi4JEvDxcjC0G1nCAotpiVy3zSoA//
         6k4A==
X-Gm-Message-State: APuU4Z9TyJ/HSqzXWyMqlVkh44fZMRK2u1XujmAjvfi+tz+0yxgSpXhu
	Cf7Mvjou1GmMOcObzUD04qHDxOo//ULl1dGH1HAk7vv+6XfIq7OxP0Qur2pL0xNh
X-Gm-Gg: AZFdTZfSa5iHG5JG5LoMlZZiK4EFB3z2CDsrEEz/0/+APHAtp30sgLfgBPWeyfy5dx/
	fODehqeU697oq8Vu/E3xmPdDar+XRt43TZPl4vewMhi8/jx5edor0xcGd1VL5wHByvzqWsCjX7c
	kMExSDeH/6im8TR7E6usZaebfcbvqdOcQwnBdy6xb89hZthcUYGiJhN7o7/8twVRDfrRjBFSUzl
	aTsynZkcpD+MMz7yHFUbFbKUTrbho6OhBWohyacR9BOC8MvEeJeGVgtD6aI2BJcBVWaDPjPAj3a
	6lpkK+D4UIqFUkg42YUD6KUgBl1kO+H4jW62GuYIyizzGrCAssN9LDLfoz4XBO4M/Cnikvy/ioA
	7gIEyPUF9EQk/oGl2lMqx/aUpaYiGlPlMkV+mfrDU8G6mFa4mEeVat5MADwJrq6izuHq8Fwqu3A
	7f35lCngkD79ZReeZNQPSli20EADshDXAOeMWlIbAaWYn+nWgsDU0N54o1xAYW3nmQVPFubI8ir
	30FwNROwhzcLytsmnr32h5m/dMm+RQkcYsIuhl6bod7pDKhsJTiqUBlwp/iRmdI8dI+DBNWJ5I2
	n6ijGi502XXxVhArdq5EVxoenIqcw6W/JG1bn3CxUca1NdeHXf5ylRiwMI3eyji6VBRZ11o2shA
	UjNRfHaaAiOWBuhU0NWZchUnrKhu30zmB9Y3UzXL3UIU6aF2ujoDT1J2B4qROy/p1eEl/OEPTPp
	BY
X-Received: by 2002:a05:6102:5613:b0:7cc:2cd0:e73c with SMTP id ada2fe7eead31-7d7395e3287mr30955266137.25.1796330791788;
        Thu, 03 Dec 2026 12:46:31 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm36741137.6.2026.12.03.12.46.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:46:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v18 1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Date: Thu,  3 Dec 2026 15:46:19 -0500
Message-ID: <20261203204620.930964-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203204620.930964-1-luiz.dentz@gmail.com>
References: <20261203204620.930964-1-luiz.dentz@gmail.com>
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

From: Kyle Pepper <cochcoder@proton.me>

Do not let credit indications change fixed channels or complete pending
connection setup. Validate the channel state and mode before accounting
credits, checking overflow or invoking its resume callback.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Kyle Pepper <cochcoder@proton.me>
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_core.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a375..5811c3791993 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5572,6 +5572,16 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	l2cap_chan_lock(chan);
 
+	/* Credits are only accounted for established channels, including
+	 * the ones waiting for a security upgrade requested with BT_SECURITY
+	 * so the credits granted by the peer meanwhile are not lost.
+	 */
+	if ((chan->state != BT_CONNECTED && chan->state != BT_CONFIG) ||
+	    chan->chan_type != L2CAP_CHAN_CONN_ORIENTED ||
+	    (chan->mode != L2CAP_MODE_LE_FLOWCTL &&
+	     chan->mode != L2CAP_MODE_EXT_FLOWCTL))
+		goto unlock;
+
 	max_credits = LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
 	if (credits > max_credits) {
 		BT_ERR("LE credits overflow");
@@ -5585,6 +5595,13 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	chan->tx_credits += credits;
 
+	/* Don't resume a channel with a pending security upgrade, it is
+	 * resumed by l2cap_security_cfm() once the upgrade completes, nor
+	 * an Enhanced Credit Based one whose response has not been sent.
+	 */
+	if (chan->state != BT_CONNECTED || l2cap_chan_ecred_rsp_pending(chan))
+		goto unlock;
+
 	/* Resume sending */
 	l2cap_le_flowctl_send(chan);
 
-- 
2.56.1

