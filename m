Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416164;
	b=kNHY/RYFF22ppYqCF+4EIMvzc38sW1G68i1UNODK4EhpVYfJD55iKFSjNqNLU2/lIKer
	 HXGRUMRh0+TkY3SNY0RKDZYSjI7NGLKzhpHVxs6sBbVMU2teWJ+wiLOpMPA0xjlfDn+dc
	 2VLUJ7jkyda79f5TDMvG3RnYUWciQhCUBiiqFtsYqECDiDnLw8E8Atr1SkLjrwn298gP2
	 hsk2s4PMYCCGnsRIkwPNO3YzBwzrjelFSKVm8qFjZNwjHbn6nVPDV61X9XC3TZoBHq3dN
	 Sm5xbOZXV/9ns6JJkAVzxItSLG+g9DAlxFEZHb5l+iUJg+IkAxLjhPllbbE/VSzWtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
	b=VpiNhbxD6fbs1JsjOceqEABh5Mly7AhAAfeM9w4/fubs7Bu4JatdUm0w4entUXXufyuf
	 AL6ZvEZ/NkEaZaqYXNfY0BnMPR3ztnYt4q4ClOW8D8u56JlSLogu22TqOfMm85MPVysdC
	 144I5Gz4WUYfNKT67PtWStAcKeEXDtufHaan2dpyOM+P6mAsfX/w6tqhYz8BAGEQzvYmi
	 2pDn21m8gV0u19R9wOY7BKL4m7BiX4wWD4vIAlQWqNBh7Pvczy8RwmU8kTX1U2S9pgjZF
	 HIcDIL3qj64RjdFez6SNEgw7AhcElan/GEeRskFH47DH5sofjLSG63/cSeFZBTrmFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uv9FNokm;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D5F606A681
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 20:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D5F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uv9FNokm
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso407984137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 12:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416163; x=1797020963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=uv9FNokmF06q2d8dGGGZ0ajjVW5Zgq9XMwf8s/fKN6OXuF7Cy+3nJ3HTeQGlzcHu3A
         tlY1QEE53ro13XpRVLNAOyHptmsSq2SQYpS1OGItuWTqb4T3NlqYxrkgxKGv0mGzA5JB
         Ysqcz5mBwSlkv09LDMuIo/xoQD7FV14y+9s+yxMk5kcEsoXBQ5RY54AiRgAcEOV5Ys0d
         VpK7shIMmcBUbb50I7C8waR+VeH+S3qtXoCoy0ITkcxi63jWPseyTFIIBpWvW5IyQznG
         zdshdVOc7RpHUxZQA5RfAX9fEEYWr98Cp6G2SbzUu4pBJaqnlLB+pPBq79SPyvm+J+5Z
         M1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416163; x=1797020963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=v1Sos0w7LHNbHUuE/BdPMbl2jt+mbx4U5xZARUXqD9CBKbHhDG79/5qfKMy+eVevL5
         UodqInnf0CaW1M+ba+iQUNqJA1+H+3g03QPBVROjgO4P4fYAyQGjjSIsC2gMkv+mvcGk
         qXExzSKnjcZM8KLflC9f94yNv+8XZJFJ/e5S6UYUJFy3OyQtafyKA44WIuqew8pwcRqu
         e2g7ZUWXgLSfYQ2n5CCRtK/9UcmDW9wSOcXZ7p26fgVOme0UZfZVw0RNz/DfcvJ8cpBt
         8yz8Z3uo5nUcQ8ADEgveBDRz+PrlAKso4FmD5bplIrKedZWIPeEKY9hGOPuPKEYXEUa0
         r2iA==
X-Gm-Message-State: APuU4Z8H7dqt1ctBeXVz80ycHdhBOUO6IulRowmf3i1+okO0ZwaChkYW
	u5hCngaMueA/qhSXkDlEfZLmbgvmC7mx8LIWeMLk3i3jTM+fpXhm3vf6i70OhEqd
X-Gm-Gg: AZFdTZcaFBzNWWVIJ6sLgUwJVe223R/vWiothrm8lRpzb2h8gNUepxiHFsdpQSAri9x
	soQ6aCgAkWrfbiaZ9vAf2+IHQ+ncx16V7Q7VrwFog0WGmAnnpcBn7RbWuX3KtUyqs1Y1fOq5mWJ
	YFTJKFsx4OczZtvWu1Vpht5iWb/A/6ZnLzUVl301/2GsUCU9wpGJkPcbr6iZ/Cc2pwFmf0oP8zH
	0I4vFGtV5WA9FhN8hrymTekKQKy0qX1Ldd2TYRVYeU74/nHN8FFm3Bv0XeZ+q/+7h8el5Y8eohW
	1cUnuwxH0l3hEPlwq7N9ur5yO+zWN8sBO+lhy/i6cSq7W9pO+ado+bbuldTxJQ8+6E0xG2YFq7X
	eNWetVN7ZrVUeYhUod79TFIN5oqbSJikLUPElvXMiqJdzkVVhMMwOZ98VCPc7YYniAmhRiN8gFM
	oMYM+2+OxnNtZ12VMoPZfw/RNnUWwCvcpFS1c2MMlDfSxyDO9h99n2hn7VMnvPqyokdb8LISxqf
	hl25xdFGiD9WGi8xxTy8kx2q3+ERZWKZPBznKvRN0PQhqgFq0NDL4I5U2rBwk/iFG169cmkZS3M
	gbizYjdDZjlwj2YQHNHBzxS3S2A4XyhIeK1L/dgTp4AC/D+UChrQ8yNCFwoQRGJsFr9RSaJ3dlz
	K+Aejha6+oB0wI9poRIiMzNutXR8HuPPv9ZcLCySUum1Q70mErq4uNuZbuYiEzKkDojWTnJ4vqE
	5m
X-Received: by 2002:a05:6102:3754:b0:7b5:4700:3a58 with SMTP id ada2fe7eead31-7daec85e84fmr3099016137.31.1796416163014;
        Fri, 04 Dec 2026 12:29:23 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97bd767sm1473104137.10.2026.12.04.12.29.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:29:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v21 1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Date: Fri,  4 Dec 2026 15:29:11 -0500
Message-ID: <20261204202912.1336184-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204202912.1336184-1-luiz.dentz@gmail.com>
References: <20261204202912.1336184-1-luiz.dentz@gmail.com>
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
 net/bluetooth/l2cap_core.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a375..6d1f56ff8059 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5572,6 +5572,19 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	l2cap_chan_lock(chan);
 
+	/* Credits are only accounted for established channels, including
+	 * the ones waiting for a security upgrade requested with BT_SECURITY
+	 * so the credits granted by the peer meanwhile are not lost, but not
+	 * for an Enhanced Credit Based one whose response has not been sent
+	 * since the peer doesn't know its CID yet.
+	 */
+	if ((chan->state != BT_CONNECTED && chan->state != BT_CONFIG) ||
+	    chan->chan_type != L2CAP_CHAN_CONN_ORIENTED ||
+	    (chan->mode != L2CAP_MODE_LE_FLOWCTL &&
+	     chan->mode != L2CAP_MODE_EXT_FLOWCTL) ||
+	    l2cap_chan_ecred_rsp_pending(chan))
+		goto unlock;
+
 	max_credits = LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
 	if (credits > max_credits) {
 		BT_ERR("LE credits overflow");
@@ -5585,6 +5598,12 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	chan->tx_credits += credits;
 
+	/* Don't resume a channel with a pending security upgrade, it is
+	 * resumed by l2cap_security_cfm() once the upgrade completes.
+	 */
+	if (chan->state != BT_CONNECTED)
+		goto unlock;
+
 	/* Resume sending */
 	l2cap_le_flowctl_send(chan);
 
-- 
2.56.1

