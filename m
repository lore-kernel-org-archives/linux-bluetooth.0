Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927391;
	b=EKh8RsAOTjzG+aybY2oluuS/BnAC5LS86S0MWs9jXwmJuyL69urFWh8qEDN2grSvh10Q
	 omIW7ZaIF0TJ8akvHkBpsAVurcUznlDgk3jRus1Zy9dfgcGxy6WK2aX44/BG7OkS/CiMD
	 9JVV/SUW9+OnVfIhNIjuKjO0JLC1QqtqkQeomUTkDws44b1bv79vh+ZD6Mw7yhSEZlZGx
	 0542VVkEmE3C87AwX6u+eTgp3QC6XdNfNZImt5UY98YxOQ3SeHYst4phjzPdFIjaRyE4k
	 z49NSqAGxSJOHw0YtOtmoPhplBsrhaJj1aSFDRENfZz0K1jTGzLWpl8sONP8guoe68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=N5KWlxn7c4YhEyKjUHFHo66E2m/RDbTOOKtZePFOtBCpi4t1EOA78upy51/9u1s340nF
	 CLO+R9N3/9EvPgA4gb+Pnl4BoYctvWAYA2zeIahrdS7qbLyvnuXKzyPnaXhRPMAcF1E21
	 9VBrfmBLA6k3Pis4uIT89XpaiD2rlfGCRFX+ZhLaSpf2Xr8hPn4Kn9Dl4+k3B8janWP1e
	 1UF4Nm5Srz07qHRaKIWuBNHGIRV5XuamDJFXUV/KutmvFXEcJX+mKIc3A1W0DQLnfGUVB
	 tpssVutWbSdAgZCRCk3a7lDalezqplUTnD+vizk5VfxOkUz3xu2w5KgEYaMKYl+XT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iwGU/yhh";
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B0606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931B0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwGU/yhh
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7db06eacdd2so48506137.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927390; x=1797532190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=iwGU/yhhLrPNpko+FLyxfl08jkpRxIlzORT5cZ3EroBM9c79qpwBXWGhKOxlpjJpGR
         y48fyMq4zGe5Kha3E6ew7DoT3aBy0zQzmdq8deCsvAcFAWb+L2nUbjI16kt1j80tSrUM
         tVcmL+7zYnO66ZAxfNbLtsLpoFeuiWLWl35ZXEv+4OkMjgt7HTCYKvV+5QQdHUFlX/eA
         cd8rUk7teHvQ64DqqQjlqyQvUFsEIEI1K/HlaaosslHiPinP3OCIkw5zz+v1G+gBB4ps
         2q4Nuqhqez1h1uBj6a9XNpGtrMKU7M1b9WnLNKVcQtdWTEgjJXyFhT+H6hdvAm4DyqtK
         sj3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927390; x=1797532190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=T7clpJI2gdRDMSFI+GdKGn0JxbQgd7q1QPs6WqoCKnZgIhTh8GzN76FiZoLJn+6b5o
         xYqLJmT2jlXSuIFQAnj4z5S91hvqNf81bB+R8nSOA+HeLl3oSZp0WlDs0GONe6BPgNdG
         VH+kqn1vDzBY4hVO/W7MEVrTrb8zF10LRuVME7dNJA6AyBGm4PAlYdBI2iIrxYuRBLux
         DDFHjCmxaUshNMqDeWAszK//npSgmecM9o2YeblyCJ78LrHHhHi7BKJAjdCyclzYAoIj
         kWqGVoK7222DIJNZ2EPktnHAr5wcMlxHoxMtfFCW00+1kACpLfuDfLR5luWiUb/PhOfd
         eqmA==
X-Gm-Message-State: AB4q+uEOP83W46aBZU4BVCnT0SCFUAqciqk5m6OeMf0I7aOPsfQEAIV5
	eJbMf+fJuB7vKvmf5PBXUuos/5Z5jTgNyWvDRH0FBrO8hNb+puBIPX1l9DslA6YA
X-Gm-Gg: AZFdTZcslpN9y5vvVj/lHcJ4GTVKdzGVYgOAp548KvYReSEsAC2JQbacL8kL2A+rila
	1uB1WoppWLPovmnlk0onqWW7ZmkAa+fzydH0mdJnl6hGVOMEU/n4CbdxSsO2ltqpfLTDz7YO2Ah
	eg+L5Pk2wWZPebR1b+zNqX9qw7F1EWQ6Vz+qF7tv3CgE78rUBV9QLoPbJO5Vfgv3uCdKCsqLwoe
	+gIz8/00eamS9pId2phCKSnFhTTkkd5Pl6OeDOqkAt0wqWDMfIPJSnn+QFYu3hq/VZIwOEvbzDs
	yN4V4TvmYtNc7Bdu4aNLPDaNFAapwR2/X5XeuhXDLu+utEXp2tIyWaTnkHCo+TRSsq3My9qgg/M
	ozNM7PMyyKtzMyB8xmPe4qMYf/Q9Oh+7jxecjbMCud46hznkvWPs8xazJD9M/rFa85NV3t84DUy
	EYt4V9jShaUoDV/oLORZb+ersZC4A60+LujQYbCMZB9GQMsBubru5FRTKaUOtaIFNStjl5VkTEw
	QrIYwxPWAjhYgkY4oPNdvtejIbIPDCJMG2bzKS7w8KguRwYOJfz+XXTn1yuG0G3r4cRu13A4FcT
	7i65SQYQi5jmaBDfaokiQWN/AxTm1rMBa3Z4h8HV//oNh7+FlJgZR3faALWjwJeYlmRQtQmxfEL
	naIbLp3Ai6+jDVlLqNPt6FPcCmiRd7ncCyuoUKp8jJBSk5VU3UXR/KeSl
X-Received: by 2002:a05:6102:548d:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7db48ec8174mr4285869137.7.1796927390634;
        Thu, 10 Dec 2026 10:29:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm2488425137.7.2026.12.10.10.29.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:29:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Thu, 10 Dec 2026 13:29:38 -0500
Message-ID: <20261210182940.3737252-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210182940.3737252-1-luiz.dentz@gmail.com>
References: <20261210182940.3737252-1-luiz.dentz@gmail.com>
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

