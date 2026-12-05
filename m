Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452589;
	b=n+KjWC4/e4deKKh4I+o0HpsBeLaKaPnUxDJoFIDsIYrxP/ptb5g9IcJTdSRKJ2z3rUoK
	 jCM1Aex4P2i80CoAyh/GmXl/hPJt8JwX8SF7A17y6CU0zLAZbKeqX8Nii2WPvIU+IVE75
	 vWx2rICtrmfRT2lljApaMJvQS88n73fAGTdbcWTbX070yNA2GFyfbIdG5COeDOzf2edX/
	 18g0UF0xMDljun+5b/eOgPOsaIPStcbTw0yfoK05OnVMwIB6KjtggbAZ0iNOxQhTFCfaY
	 8F07ZNKj5syDMMxw7ytoWcIKvzc5X6hU8QkxOahiYe60WJD/Yq1GkO4EOxZYDnMtH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
	b=no/WMDRlTu1fw22ePYMUcdFTUkAGbW3Z4Pw59NlKQ2WzhPw44kJ+ADWV9y4mS3eeEte+
	 ibvTdkrFEnWGZsXpkWOaDSHR/hk32k9TYINvVvAzzsWVboXY3Ub3wxtyK+hXS9iM7jwUc
	 dBaIzfbAEgwfDEXq8QvvTHPhNo+X1KfLGh41xg66TzVyPpknR8bYsamlS9FWO0RL1Gwej
	 axJ7BlFRzsEDt+bvK2NnQ7JFBSCF/jOAjfmMP/vq/NPGhBBv4oxc5AGU/OrqUiRus7HzC
	 /tDlifoFAO9M4dhEuH8Ng7lHw13h9ifMW20/lWo+ecZ8D7NOM6U75yqr3FBXz0ahd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scMJHSOd;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6904C606A336
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 06:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6904C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scMJHSOd
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso3928987c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 22:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452588; x=1797057388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
        b=scMJHSOd2+DovVNRsRNtUjG/QtDcHxc4UBIJ7N/7JhMcLjT/WTdXZavcGNJQs1769m
         zCV4UfbAuUIhKt0vPac0nkLsNs8VKB1s5qGrpQwmQ5X6vG1P3sZsrFEcRjV3xTahSeOm
         WASdFxQ66eR9SwfMjxnKbp6RGwzcNaqP4U8XgZddgTQWw25xvaiYvpAoO58En9c2IByd
         1ayfEKoaVYv1p9qpO41E1q9Bhm9QsQsYnLQzd4hVcYPt+Vck5dBiQJ7lP/5A7rmaBmlx
         xLPvo6XGd0sgsV5wnCxGWhbtwt1UNFSc3tdlLhK11QS4yV4IXuU32T42LCEDYwhYCjRS
         oy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452588; x=1797057388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
        b=pr+ktd0aWuqMI9cTR2KpJEwxkixr4PnQr7sN8vU57gL6AwdcgR9+NzOCcxfFqKHUyz
         Uuoj5HQhQDAMgxBds3stakXky8N+omAyg62gSZ7ub9xOk+U2Bj0s1GOYdhrtYGYWx+/9
         7gOiul+iFV1A+nqnQLmtQJCKAaj5v+sp46JUyAZ8Y4UG4ruW1tyvTj219yjLHNDK9C8n
         eD0Fe9lRX12ajUQ28zalPgQ2lI6IM4NSukRmQEYYe4+OWEGbmn9uIvkU8GB4HZvqCaW3
         PT/V1vleLMBPa+Rdgsq56OGI/Y7vQX7uv5LDzKlb+MRY7J2LmOyDfyPZbuSa9t8QPxmx
         BIng==
X-Forwarded-Encrypted: i=1; AL+hErHAZQDbC30P9bz2Rd3kDBPpgRmFNz+EvdZOTPldfbNPcApFrs3YplORoDS5Ek6MlUxfUazdmpMV2p+iX8ejVFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LdKg9yXRvfSLZ65gxI7zQsTRWoTknmxhk43n+vWa2WKVdqymh
	y41zsAs7EQaH/XWIPuoYxC1tlFehjQssNI/zZe8xa6qsZ/jG320iv8Z1
X-Gm-Gg: AZFdTZd6YT7+vRBvjRnIjtFgwZMzCRseqX6Pti9PyEL/WfhonrodC1Aa1zCOBDtEdbr
	JxfWEqJMNXCDbwEjUsfhodYnG8OA5zggn9TJrGGmf36c/48VrFg0dV0JwMZKCdmBHBmhuxMd16w
	RCwcsPZo5lvqlUMYxuD2yUggOQfzwUahruiwMyiI1iI9T+MwcjjzfSITfhROURB3BINngoP8+xU
	UV4t6CjXT80NMacZhwBhKqCaQu9RWKuLSO73/QN5oHE6KFQ3g2w1NvkqGAmwuOtm+pYzP1Z2Ded
	z+OUhIs3U7UTZBYgZ+Ob5JaAjodSx5m8ILI/SUPHZIfL3gdOYKGc8AUEbRmQGOxXIEz2b615qo4
	UK13YT4AV+42bJOglBON5HbDMnuBT+fVnXI/12PDBkiLOe0cBRAMl6yCMb0G5mLFV6lUQtAlGUm
	NK/sbf4WlSpxw2WymYv5qpU/LC5noH+E+xe3ptmYWeNx+9/bep+s71kZzA42VzI2nVXj6grXgBw
	yTF9eiXvgVvLO/dv51nXPHXkRk7k58RqIzFFqVvru6LpkykOl0iFHG8li+qNUhRZYtAFLIA7LAW
	5gEsRDHOrlBK+Hrknd++5MBkfEfLZQoX7YCzLqLOf4NJ8xkmKDjnalXglzvEQO8dWJA=
X-Received: by 2002:a05:7022:b19c:10b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5d70e3880mr4166976c88.19.1796452587547;
        Fri, 04 Dec 2026 22:36:27 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:27 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: btusb: Fix double free of ISO skb when reset races disconnect
Date: Fri,  4 Dec 2026 22:36:09 -0800
Message-Id: <20261205063610.2523018-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063610.2523018-1-praneethb2002@gmail.com>
References: <20261205063610.2523018-1-praneethb2002@gmail.com>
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

btusb_mtk_release_iso_intf() can run twice on the same device. An HCI
command timeout schedules btusb_mtk_reset() as cmd_sync work and that
reset releases the MediaTek ISO interface through this helper. The USB
disconnect path calls the same helper via the disconnect callback, and
btusb_disconnect() runs that callback before hci_unregister_dev() drains
the cmd_sync work. When a command timeout and a USB disconnect overlap
both calls can see the same non-NULL btmtk_data->isopkt_skb and each pass
it to dev_kfree_skb_irq(). The second free of the skb is a double free.

Change the entry test of BTMTK_ISOPKT_OVER_INTR to
test_and_clear_bit(). The first caller performs the cleanup. A caller
that loses the race finds the flag already cleared and returns without
touching the skb or the interface. The trailing unconditional
clear_bit() of the flag is now redundant and is removed.

A losing caller on the disconnect side no longer frees the skb itself.
It still waits for the reset work inside hci_unregister_dev() before it
finishes.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 489304e67087 ("Bluetooth: btusb: mediatek: add intf release flow when usb disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    Leon Romanovsky's series (v5 02/33, 2026-12-03) fixes the locking on the
    claim side in btusb_mtk_claim_iso_intf(). This patch is about the
    release side.
    
    usb_driver_release_interface() expects the USB device lock, and the
    reset path does not hold it. This patch does not add it. Taking it in
    the reset work would deadlock with btusb_disconnect(), which waits for
    that work in hci_unregister_dev(). So that part is left as is.

 drivers/bluetooth/btusb_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c399ec3..1fca69477292 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3056,7 +3056,7 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 	if (!btmtk_data)
 		return;
 
-	if (test_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
+	if (test_and_clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
 		usb_kill_anchored_urbs(&btmtk_data->isopkt_anchor);
 		clear_bit(BTMTK_ISOPKT_RUNNING, &btmtk_data->flags);
 
@@ -3072,8 +3072,6 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 			btmtk_data->isopkt_intf = NULL;
 		}
 	}
-
-	clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags);
 }
 
 static int btusb_mtk_disconnect(struct hci_dev *hdev)
-- 
2.25.1

