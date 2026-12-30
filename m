Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632475;
	b=nP4cMh+8iXaYTq35nROjky9KOcdtqmNU8OwVYF36H9/AFwiv6kXErbuP5R7b8XMoAjPt
	 JodGBL0brEusmx0Ll/YspbxmRsH9us3vhJu8JXllUqFGH0AfZBsOl5glzUoPF2j63pGQP
	 gBkJ3Hvw9/IYd0vjuy7RTSylzj+PkxywbRA2Tc7WqWfhUldjEXt0XkQ8TNi1Zil5AxhY9
	 0TYkoscHujoxMtNmFeT4psFht+xmV/KbTsRfojnGOXcyBRT3nxkLGpIh6hkxcYPTA0gaK
	 wszeRWKMOfBSR0qS7RiFmepylfI5+SLK+O6PrejRt3hciatdW68FlEI3pruzLiTPGvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tPIaSeEDSi1yYrVV9GI+S/7fOnBJCqlm4+wNGRBL2cs=;
	b=J3/mavU8ry4H3vSfqCoJbIOy8Sn6J/BPVuv2++qXLrci3T86jl85b9WcR/2yzh3UhFaM
	 oNW11ANFES5hAA1xKT/YieJfsqlNgyx/WKtOcvkMB2KBzpUUJMM2NOmZB5bnSysrso3y8
	 r4D/wxMAxIkYx+AnGjPYANE4bFeV8aR6pX4aG3Eua17G3JKwpbk/jIRb+rxt6fGIOYP+q
	 9ZhH3LOpSqfrRxJAXCykcDKHHiK8MFVS4SLelDbQgExtnO2f/8w+reJk/mo+EGTeU8rwE
	 A3MTOBc4l0laWYTTXqtIqbdvmhlGZLPzMbDxcF1M9xqvKTwVnbEgayUT1jIWGdH8Qtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2QXzWjG;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDBC606A68C
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDBC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2QXzWjG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso8344015e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632474; x=1799237274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPIaSeEDSi1yYrVV9GI+S/7fOnBJCqlm4+wNGRBL2cs=;
        b=V2QXzWjG2up9sWRqpKwxWaOoSfZu6mfMv2JwIPh7miSWRSOogApBRJjg1eGX9ST73Y
         etnnqlxD2i6n/FzZASomX1ASkzvHnpEAb79euMZNX7aP6nkTmShoIQXCfCQwra7Qf4sM
         8ns39D4emRlI02oGT9T7vIYxe4bA6n+w4Eg3QDNbR+XtBp2FHS2rZgspk5f0vTe5H7P/
         0pBGVwiu6VrLMX80i/jwBz+3R11KAaOYvCCwXiLTxghycnE3vecVm4erMao+h0Mu9Hf5
         JaNL1crcIbbBD6ek6reKi/kGBzUUhmE48PCGTaUrd5hP/ikCXPHi3uB2HRxfaiF8pv52
         8/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632474; x=1799237274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPIaSeEDSi1yYrVV9GI+S/7fOnBJCqlm4+wNGRBL2cs=;
        b=rtWlJUjx5RLz/4K1HCpFjtQe8wgipgTckqRiHQYR5LBweNJsHg5y3sKWZT4Qs5+nji
         EbrtuTo6ofa51B6e9eWyZeDTzjLPxxhmO7Xt2jiUL145DMlwtbPpBqqo/rstUA+0rJCR
         aJD+6teCpZM017stuxNw1evzayJ7CBrYLBbDyTN2eZ7uHAULh9dSkb2Jbbdpsbr/+T6V
         IWgEr1yG23I6BWCjFb8IblJV6Rx+eW5gdCqlHlp/acT/IKxoEpjgi7zkAYt3XiymvfbY
         FyaQYBdaKfX+lbMyvqCCrq3BSnws2yDFlhur1CpS+7UjorYHSZ4tuncz5YjVeHYVqkLB
         dtEQ==
X-Gm-Message-State: AB4q+uEhK1CxPkgXbwSygONbeOR4LuLa4W4irTWN3vClZuoGhFXqAx2F
	xBzEpa7HyVfxj138Cu14GZl5JyTnWqoZATMSdLTN6c0uOoJnJ86iw8Vbt/ZmBQ==
X-Gm-Gg: AZFdTZdoPjQgRUsh7YPxuemqE4hhXpNTVmqLErKT4rZWkSjT0EwkipwsfpefxIqeT/w
	gddotMf2hVHDqo9yKciqMVxBkjOiRlbUoeSEsmbzSqaXKLhVpxU4IOJxtkQXXwm3Y3cutSEmXCN
	/Frkjk42BpPGCI7kdUE0CWp1QHJh5BW2tF2Q1+rrRCkj82MVEiv87hoYPJq/Qvjjq2gZJXsmYhc
	ltOnmAsTXU0SuWvAq/Cbd6F+kc/lEZSXD6betPO1P8xIFDP0bd4ozblc5tpzu1OKR/qHon9Mfcl
	uwmAAD0frsydkDMdR6a+cKnHxGV2qACAhXLHkKduRhDfog1aqW8dmFQ8QJlvBZYdW3Tkm1284W4
	YrbfEtzNPdXHJhoATRJfWU02SkYXf0C0YVuzB/MnWGZpCnP7OKfjthS7ReMdJ2ujVC/7X0oYiZu
	o1CIz/I53tA1kB99bgfskRNQW7xupWq8ona59ZDZpkPg9KwNud0eZVq0EL9wIl5ympmg1YrhOyA
	rR10eRFsUt9xAXWAWybvcTVnDpTiD2pGFEzDs4XZsqGw+9UIGdOi8H+KY+HWDU0Vu2vLbOwsFPy
	sl9p76gnaNbfbWTLRfej8+q8tMMkk/TMbz546lrpNArscQiwtaA9KEFIUgYq+59DW0/SbgCt2Aw
	=
X-Received: by 2002:a05:6000:454f:b0:4f1:6ff0:ea3f with SMTP id ffacd0b85a97d-4f16ff0eaaamr7870527f8f.5.1798632473654;
        Wed, 30 Dec 2026 04:07:53 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:53 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 07/10] emulator/btdev: Allow disabling what is disabled
Date: Wed, 30 Dec 2026 13:07:34 +0100
Message-ID: <20261230120737.1566024-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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

LE Set Extended Advertising Enable and LE Set Periodic Advertising
Enable refused to disable an advertising set or a train which is not
enabled with Command Disallowed. Disabling what is already disabled has
no effect (Core, Vol 4, Part E, 7.8.56 and 7.8.63): succeed for it.

The kernel sends such a disable when the answer to an enable was lost,
as the controller may have run it.

Assisted-by: Claude:claude-fable-5-2
Assisted-by: Claude:claude-opus-5-6
---
 emulator/btdev.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index b6ac31f2b..014332317 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5931,6 +5931,12 @@ static int cmd_set_ext_adv_enable(struct btdev *dev, const void *data,
 			goto exit_complete;
 		}
 
+		/* Disabling a set which is already disabled has no effect
+		 * (Core, Vol 4, Part E, 7.8.56)
+		 */
+		if (!cmd->enable && !ext_adv->enable)
+			continue;
+
 		if (ext_adv->enable == cmd->enable) {
 			status = BT_HCI_ERR_COMMAND_DISALLOWED;
 			goto exit_complete;
@@ -6623,6 +6629,15 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	if (!queue_find(dev->le_ext_adv, match_ext_adv_handle,
 					UINT_TO_PTR(cmd->handle))) {
 		status = BT_HCI_ERR_UNKNOWN_ADVERTISING_ID;
+	} else if (!cmd->enable && (!dev->le_pa_enable ||
+					cmd->handle != dev->le_pa_handle)) {
+		/* Disabling a train which is already disabled has no effect
+		 * (Core, Vol 4, Part E, 7.8.63)
+		 */
+		status = BT_HCI_ERR_SUCCESS;
+		cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_ENABLE, &status,
+							sizeof(status));
+		return 0;
 	} else if (cmd->handle != dev->le_pa_handle ||
 					dev->le_pa_enable == cmd->enable) {
 		/* There is one train, on the set which has the parameters */
-- 
2.47.3

