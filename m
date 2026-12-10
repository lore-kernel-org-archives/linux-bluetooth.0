Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931085;
	b=biAtZtmEtxCGs2H+cCl5JS+T/oMjTEkSAP8WZe3ZsukykMrt7SzztT/ww2/+ZUX4FK2Y
	 qf4DZPYvE7jA6uHXRVsf1DAGkDJxMEjxoBZI2ugYDNFa+JZrtH15zr9ByT3ZuGRivgJyc
	 m8NiEVH7bLTORY52Sy0EEA7R9TrpOuHAdmVoNuP91hBUK5+vW96jDXok/+1Z16lvKZCQz
	 98Rr4RCphI1lnEVA2GY0l/Jig3I1tHalHHS0vPJkjr5HyTOAKvVg3jlZampxXo/DNxKWb
	 S+989XrYYd/FPj26RxQJC5G0Y+reqKk+hLRfjejuP/XVwyFwd46WRpmKi3Ur2YoC4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=oFBMN55Ww8WdxPnPz1kv6MOD8CqUTR7N1EKpDvihIJNKCmrcHRDO7WcPJerbY1AjhvCq
	 LaSaljr0qLDAj3L1Rsghb7qQjTXnUW+5wHwke22uvzFgoXWCMS9OpAeInFFrEG8f3Lb9j
	 7bMaF6wGuPdaj3eaIyEVZKh3uwTFImjr7w1mfk7K5GwnXgfEEjclOmHxs0CzyMh1nX0F2
	 YxDAaxkDf+f0XT3GHQ4L49i2a6NL1qmzG+VgrdE7c3WbRLRQFTPtkYTErwFtnp275KzIB
	 1Qtq4OM2NYuyhYZnAkTJS1KnubNNmjZ3hrVh0PB+xZmHvvGAkDYReSr7maO26uw2eNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRPFh+Nz;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692A5606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRPFh+Nz
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a103509210so19517241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931084; x=1797535884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=nRPFh+NzTDyzMjmDJmTIL8m176sfUU8dmBhYFotHvr+OwbtsXBrYo5u4Bd5dK3qo7K
         Wu5ikqyhMEgShZpddyYmRAS7g+fhrA6Y1vYHjCIwWeBvjFn3XzXPvToKG5XQUPFnxeZJ
         cRPW1Capl7THMU54XmAWnQpTlzLNfCPdI1xwyb/VBEYor85d84/KkC9W6WyTGujRQfio
         S6tuuRc+vY2cXdCPr3UQ1UimkZMvNQJYfB8v24Csn2dRZ2RnHi0ed3QHqUdUfmNyovXg
         sUfCzFrvkhvSGVzq4TTTxnxgHAst/SAdS72FLg3bHfuZMJl7HU8eb3z9kTfCGYC4H9Ts
         BHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931084; x=1797535884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=weWm4/nzKU2CGpuTnFdDhQd9xTa2JjaPNSUXtr3h9PlqM5qSNXZYOIW4kg4ROJavuH
         bJe5eizBFPUagPaJ6Qz66JG9Su2lmlr67Td26DR8dzmCZlokRN9C/SmY7B5BJszj3xOE
         b8ASG3it3kr5EsfnnMzlxFoztYZFYmXS1IO6EYaSm/pVF2SDTG+jTAjTVViaP5FyVVRT
         hoZtGBuU8OfoBj2NG7MZmgUsLF1p/XEKs788YdJwZcjzOCXmkoqbezVK249vLAlpeetv
         uVFxhfpOh3TLfbJ7UT0RlI8M34sjzVktCXg0gEjVgdQ/hqpy6VAezD0O240PAdU+mx2Z
         1M7w==
X-Gm-Message-State: AB4q+uH6uFoWYE3I7oaRWlWBtbAAztiJ8EHfjJ36YDM/Z/0sfEkBM+ZU
	T57r3j7J1K/wOrgMctQTNX0OoO2YZVdAYok4Mbpluys4/tucJBH89vqG7xurM0mW
X-Gm-Gg: AZFdTZd/+mTFcd0ZAiLz9Hi+QaneQhSCstc5qhdaobf4jkKRflTDhDN0bk+79m88/TM
	ilSj5oz2bDvrR879iSZHy9HzQAKXApwi5h4s9GnB7XhqYnLZIsR+8ij8mSp9ba3pMb7UpZ/mK2J
	ZLHGBdtcX4eIQ8+WgFvcFpyRtc+hV6U6hxjNCpG+dsgYkVJ5zsCHwkqlYIvs7tnMy1EETaXXAhF
	FAIM6SDw8NKndqEm2eqUNUmFQ/OUKS2evtHO+gm1egMoSDiOJaVXf3sEzAODbU785HqqMimgLlJ
	Es/ylEn/7CdX8ktjKl1yFLF7gXOypdF1yPMsERr2OMAVW0WVkcieAcIQW1uf9YQrxVosk8mijYa
	1WwyLoVtzTaA6pOoMREXPRN7vg87yOXxkFK2rdQtyU3w0UBoaps6YgeP77D3aQQYZBPZgkgvhnC
	XXkD9eYBb1O+mmxlwoFvwexDjL6iBrjbJyhf73m5BPfACyl9XjiRiGssD5jTDmm+me1D77+BcNh
	VMKkmygrt0EDVR0TUf1aZTd6ofQHn+YoKAXJoQrdv5kag/gGZmhrKzG0VQt3N3RhjoYnM/aVCTP
	TyPPn5m1Tw39w44m1BTDzHbXVF6hQYZKFYk2wQJje4EfpcT5H6b54SIistCq1rJgwtl599c89ZP
	k/AGyHVsLb/5IjchtAVoFaebGLip67Myemg+IGO2umzJfCDREGbZcM3vL8Y0w/7AS+ZZJPxWlHe
	UM
X-Received: by 2002:a05:6122:134a:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f0676d0405mr419158e0c.18.1796931084094;
        Thu, 10 Dec 2026 11:31:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a95a38sm125786e0c.11.2026.12.10.11.31.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:31:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Thu, 10 Dec 2026 14:31:14 -0500
Message-ID: <20261210193116.3763378-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193116.3763378-1-luiz.dentz@gmail.com>
References: <20261210193116.3763378-1-luiz.dentz@gmail.com>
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

discov_off() queues set_discoverable_sync() with no pending command,
which since the commit below fails the mgmt_pending_listed() check and
returns -ECANCELED. HCI_DISCOVERABLE is cleared and New Settings is
emitted, but Write Scan Enable is never sent, so the controller keeps
Inquiry Scan enabled and remains discoverable once the timeout expires.

Queue a dedicated callback which updates the discoverable state without
depending on a pending command.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/mgmt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..51dea11b269f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,10 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	return hci_update_discoverable_sync(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1081,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

