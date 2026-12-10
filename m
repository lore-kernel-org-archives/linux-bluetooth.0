Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898124;
	b=GaI+nR1ve2xQHOCKZ0PQrh2qKZBAWZN2V2D3NcpHVnm8Q4BrgVhWe9neufwQj9dSrsEn
	 xSTYMHHyZSPGn5Flub3+GeyjInoLRlsPSVPfMn+YmeRwTL/qFbWWfNir16Gm6Y+YcYyH/
	 IZ9vCUUWNryiJICR+hTfG6F8weZR7jqX6gwtDc706DyPGWEZNEk1c8hIbmMHrvZ823VUp
	 l4dVro6KtXfWzp9UVNOcEQlKlXFaFkfVm4qpiADunHzW2hZDDA9B+Wwad/6f607RH0kEb
	 CZcZ/UCvIsTinplAoettyoLzIN97Xppgx/yWUuBFrvsDuw0Eza+dOOpokSi8fCr+4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=cDw2cDX3whv6eusAGoxg7r4Qfieo30NTXkAacsUJbLh0T/bvJhVet8nL7DiOya73juz5
	 px6126bJa3DGCFUQBG/D7SSwu2D5ry3NxrGFwlPsDELLdxZrCujsS6blhsHTsEge6eXid
	 22qfGK8AquiMCuyqfShENT0j7W7YB2DMVILAawVtcc41YKFJ37fgHGm3NRV0lNqwlSOWU
	 I1BJvvvB3MxzTr5au/8BZrTGUCGwCOzJGCv9V3aPhJAlvMMiGrATe5gXl0rS47Ddw9BJo
	 Hh48WHT8QdL7+CywDL9gLd9yIwtbZK3Fg+Ccep7vh3ePrLnlSq5Fe6XC1N3bEjfTp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLlBgAfE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF7B606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF7B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLlBgAfE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490b7266f7bso213864f8f.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898123; x=1797502923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=gLlBgAfEolHuXSCeA6hCkHGdrkwqqFxREjCPbJBeWbkw5eU1l2ln7O0UmQ/bnJl+O1
         AeTc7zLzWkDRrFS3vofkD2CAywdg/7nnUVlEdZcSJzBQUsP8zaSOD4wZBmpbW2MSXPXc
         02nMp4rSqobshsOqXMnHzq4eTQFL5gR7b4hBE6A98omtoYaEzFJ0dxFksXEStOPJoIA9
         JOOihMrbV5hEN2MJtYTBCG/gxzgWRJz1SPAhkbjc6+u3lYzR02jumCU3Q+i9UNQTBWHG
         JTblu00ZJYOVlr79z58ZYXBvayLNn49SPcHXPGYeQlE+jM34AGSsfBdHagksDmSZAgky
         aMWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898123; x=1797502923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=w77YOG8PVoSHgmgoDjrpy+44+6f5XVFp6LKnZ4kXfGmQlkdLPYPyKOzyGyS2Q0rU58
         yGJHZE8gzUJBQ3n9tmAhTj9i04DRm6Dl76xulJTTTpZpJbG48P8crYOwAMZ8eQWcQgnp
         pvqE6teo3aAXGaBIHfceItjd8h0PjB4yRP7/jYNyuKyCnIh1T7GHMoDOpr2RSCMl8z26
         tJ+h0si9SlVBqOpAFh//N9YoRyz1L23hJgWRt4Pv13nx+1yRfmo73vTbd33xN7Z0Udp/
         YEZ7zaqZCnyhr9uUjK0JZ2lh3j/UWGOLJyirZBO8Jl8IAvtHDPscCWzEZXdXquwtvrwH
         YZGA==
X-Gm-Message-State: AB4q+uG1xbvy+FAW5MyJ2cNyQEebt9n0uaexfYhmdv8+unoCo4XAkmYV
	s05IeneoZ2U5yL7BNLiH862fbadw3ltA8PUVrgCnWfrqL+IgX+gIZV6R/FKVCDrlWiAN/w==
X-Gm-Gg: AZFdTZc9Pjq3BHN1QtQBnLbS4BKu27dxPI5ZysjCyrdZ7tcMV1ZvbQy/8HUD2Acv3YX
	SntrZJGfYRfhqF0JrIFn/HpjjtaG0EyzwVWR6Kx3vzYkjk4bJEYb3c1wO4SzGMLz3Xk1KtyR0hf
	cWPWyUWsNep7Q1Bkutx5CxsMrT7AODgfoTiOz7zk71D0J4oUp6BnWDVypTKJWioLefY5KAs0fUE
	qQmXdmYMj5HuZ5AEeSOFFFnZxQIhU6fEu6tmnhosGLmCaUZnU3kycTe5GNPSp17BcLykP5MGf7F
	6B+dcgfyUVLQfOnPFukP2s6ES+W9IFDSlAiJzjNauIZ7xWIkt2G9Aw9G+T+6s4Wb6zYvjZ1MaiE
	lMo8NXU3zNujWucXigDLQDeTWy5vZr1sJcyKqT74URTbMqWHTCsrokufXoj8IBlueacrM/2sRRB
	/j4+Sb9zBWDp56VIKHO6hIFUDjTQDv6GG5+nj4HSVgrmuUCyucxpBNraCPTkxtUPr70E1teJlOX
	3Sz9211ZR1cvIpu9KqyU4WwfVrvIw8k1gEJDabFo2js0WxxpdJDFZbfQAkRx98SELhgs00Jid8F
	1P4o2edBFRXo1uZWbo0A8gtcwmUSXRcqEMC9
X-Received: by 2002:a05:6000:2dc7:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e0492219e4mr11125978f8f.3.1796898122672;
        Thu, 10 Dec 2026 02:22:02 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm13264360f8f.6.2026.12.10.02.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:22:02 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v14 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 11:21:47 +0100
Message-ID: <20261210102150.609893-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210102150.609893-1-rolandschober1968@gmail.com>
References: <20261210102150.609893-1-rolandschober1968@gmail.com>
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

add_adv_complete() ends Add Advertising and Add Extended Advertising
Data. It walks all advertising instances: on success it clears the
pending mark of each of them, and on failure it removes every pending
instance and sends Advertising Removed for it.

An instance is pending from Add Extended Advertising Parameters until
its Add Extended Advertising Data. A command for another instance
which completes in between takes the mark from it, or removes it
although none of its own commands failed, with an Advertising Removed
for an instance whose Advertising Added was never sent.

The commands run one by one in the cmd_sync queue and each has its own
completion, so handle the instance of the command only.

The periodic advertising commands which follow rely on the mark: a
periodic instance is not advertised before its data is set, and takes
its parameters only until then.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/mgmt.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..107d0b1c3dd2 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9230,32 +9230,31 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
-	struct adv_info *adv, *n;
+	struct adv_info *adv;
 
 	bt_dev_dbg(hdev, "err %d", err);
 
 	hci_dev_lock(hdev);
 
-	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
-		u8 instance;
-
-		if (!adv->pending)
-			continue;
-
-		if (!err) {
-			adv->pending = false;
-			continue;
-		}
+	/* Only the instance of the command: another one may be pending
+	 * between Add Extended Advertising Parameters and its data.
+	 */
+	adv = hci_find_adv_instance(hdev, instance);
+	if (!adv || !adv->pending)
+		goto unlock;
 
-		instance = adv->instance;
+	if (!err) {
+		adv->pending = false;
+		goto unlock;
+	}
 
-		if (hdev->cur_adv_instance == instance)
-			cancel_adv_timeout(hdev);
+	if (hdev->cur_adv_instance == instance)
+		cancel_adv_timeout(hdev);
 
-		hci_remove_adv_instance(hdev, instance);
-		mgmt_advertising_removed(sk, hdev, instance);
-	}
+	hci_remove_adv_instance(hdev, instance);
+	mgmt_advertising_removed(sk, hdev, instance);
 
+unlock:
 	hci_dev_unlock(hdev);
 }
 
-- 
2.47.3

