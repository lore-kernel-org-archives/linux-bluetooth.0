Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444681;
	b=Mf/iVHuiD7GMc2ze8aBSOmzsG6hBvSqz3Gpw3PAYSKOrJvj9io0OH5ohkjwZ/j6kvVAz
	 H6N96pbQv/zVkZH4FBAQzTjTHI/b8saFbDdzF0PuplSCY64fVII8icMwMmOEkE/0a9QZw
	 nB+UfOkUeMCeXGXcJBsrEWuwxnrLp4T/FhXBHTvlhJMEIfxKPJV4taJrZpEP2jV4o/U7R
	 Z2TSAPG8K0u504i1ZzAdox7EbbgY1LVm4BRqe4zpZe2NvfYw2XJenA24uM2o0OPbnqhQp
	 jjJNlP4SHgY3uR+m3ou/7t3wwnqASmSEx2P7ZSmOCbBOno2jb6snWL5XGPbZXB6fofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=C37bQnJqR4Ok7CYvWw1/efhi8h4T3YCb6UtP/zkQOZ8=;
	b=J1JIr2EGrWZk8tEysZbgAgTXJbkKGdQem+RHv622348casU9tArI0ufTXJWbKunNdZSv
	 Dw1ZP3gPmNwfXLfPOVwX+yhcOd6VQ6l4jynU7Dsj8jaNsIhs4tNc2czMaBg5Ty0Fjvj0w
	 031zyRuV7so/XbmGUceTwzhuxrEDOm6WA4gp/KFR/EGIu8FtgC5w35boyLFRpzKuNz32+
	 ek7SBNPd5qV2htCZWdgdZ0KR6UlTPKWUvAyfL1MOYZ260HsqOu5wQ4WS5diPbzL174T98
	 ciUMMlPFWIoWT5JAuDnLxOOX6q+52yv0O145h96nr3GGmJSPNBpa+xJjQeutirOjp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjaPmDbi;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A25606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 07:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjaPmDbi
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef43da58a2so516322f8f.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 23:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798444679; x=1799049479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C37bQnJqR4Ok7CYvWw1/efhi8h4T3YCb6UtP/zkQOZ8=;
        b=PjaPmDbitkxkDTdZEVoD827OPuKTbShxRi8NZcuAH8NQYwEvyn9TSCROiSKP5UN2gw
         ZMJqR4qjAH4P/T1L9MUS6V8y2tpgRBdzEpjOIQyRnkv5T9pCCQd4cHuMuFsdmfJa3Jnd
         6zXo0w5XICm644AAQqMMPD23dgAfqkEXF8XTemfQsjAeql5LeXUYf673QhdBXuOzCXJZ
         metI8Rw0z0rXH+mHQ9E4vhfl9b2HcEhGvJUsNvrNNjNF3GtMKxp180TqiYwHRBnJmXOD
         uL/7Kywf6RXMp/b4mX90S6etViB1Mau6YkRFyL0z2OfUNszbaQJiwbBeDNHon8Czsklb
         LAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444679; x=1799049479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C37bQnJqR4Ok7CYvWw1/efhi8h4T3YCb6UtP/zkQOZ8=;
        b=cJx4lCdTZqhvjN6mMHSkl7UfKZEzdZTaORC2amsL42g+iQX8IoiZJC1zLeejYEdIfc
         p4JUwzJMcFbhGo+clX7sJUHqTykDpMOFGm/4ATUv/f8OtQ+OaP2F8f7FF0ezL6AWWwg3
         iWTjqv1n3F7Iq/vIYJEtBL/5/L3OZfhoxdU4W09JiNMaG+u0aHitZEM/tHMfPtrPnrRd
         RDqtROIMIbYe5rVelr1NiEy/c5KyIoRGCm7Vfiyy3Q26cW/xrpFv+efcuiMb1Vq90tk0
         sIpc8d88zFRGWNXrxowykf6gQiSOCXNxG9vyCjDDmgN8nN29Vbn0g5iAOn8FNiPySO4p
         5k+Q==
X-Gm-Message-State: AB4q+uG3d5RG5ZAde/PGqSULtXUtWAUNF0AcviHstvhfa1iQzU9WIqFY
	E0CCGdS/2MMmEcZqAiksArpLQpSaW5aXzq86ok2tPUgfKxOJ9NeCbcCB0S0nyC0S
X-Gm-Gg: AZFdTZdn3KR6UxoyR5yEg2ohmUKdrqFthk+dzLtNee+FN6zHdGDOg0s6jKsh8AUvet/
	4RhfQC/83KzObaQnXRR/Uh2lB1bafvfYcG6bDYUIukpBlZdOTVb9gaH/QZU0Tay4ucYUL3s+AEK
	nBmouETitH0YNAKUtKAu5Qf8cMyEAfKRxpULDYbaSt7BgsYdzc8i4Gews7Rufzt8EwJjWQOrwa4
	ktSkBmqgG1LJVYinJVyMhzvY9zPhtFrdm9N/oDwnNpT65Cdi3X0aKSAlVywblltWnfB+prGiZi8
	xOajzcUNpWRxTWP6NvUNg/IjFUnFN7QxXYpuPSd0J2G+BRY7LXIHK7edtJ4lnepURiTpjIUbooA
	4QJu5doFz/KRsUqcXqlGgalGoFnW0Vh/72LNY+AJGCJ+z2TIeXKtEYQxdywnrW/UZvvS4KB8FnG
	rWb5+Y6+1zS+qzgXT6DMvSX+aOh6FNq4PNM2a3gUiMkxZAjr4V/cxpiRRePZ0xaakOBONS2m+rT
	PewsGuWn40oOBN7qBPXnXLZIb81bfH9J5M/uFpggRqKe7/q1+56anxDBoRyRrCpEm7YT/yehGF2
	VJ4FadEGTaRCDw9Z6kS8+p4CzKNigYFYnqiu4phgSmo4NVABplC9RoJu+x1cA/ZxQxkz/Nzgkw=
	=
X-Received: by 2002:a05:6000:1447:b0:4f1:5f1d:5611 with SMTP id ffacd0b85a97d-4f16cd7a3c6mr1818826f8f.3.1798444679062;
        Sun, 27 Dec 2026 23:57:59 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b399:800:cc48:2076:d2df:7277])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm46813378f8f.31.2026.12.27.23.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:57:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH] Bluetooth: hci_event: Clear HCI_LE_ADV_0 when set 0x00 is gone
Date: Mon, 28 Dec 2026 08:57:44 +0100
Message-ID: <20261228075744.257774-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

HCI_LE_ADV_0 tells that the advertising set with handle 0x00 is enabled
for Set Advertising. It is cleared when the controller completes the
disable of that set, but a disable of all sets keeps it, and nothing
clears it when the controller loses the set after that: at a reset, at
the close of the controller, with LE Remove Advertising Set and with LE
Clear Advertising Sets.

Since commit 75722cde87ee ("Bluetooth: hci_sync: Disable legacy
instance's ext adv before setup snapshot") the setup of set 0x00
disables the set first if the flag is set. The controller has no such
set and answers Unknown Advertising Identifier, so the setup fails:

  Bluetooth: hci0: Opcode 0x2039 failed: -38

With Set Advertising on, nothing is advertised then after Set Powered
off and on, after the reset which follows a hardware error, and after
Set Low Energy off and on.

Since commit 0ad48c88a2ed ("Bluetooth: MGMT: Fix advertising instances
with Global Advertising") Set Advertising off takes the result from the
flag: in these cases, and after Remove Advertising for all instances, it
answers Success with the setting still on.

Clear the flag with the other volatile flags, and when one of the two
commands has removed the set.

Fixes: 0d92808024b4 ("Bluetooth: HCI: Fix tracking of advertisement set/instance 0x00")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h | 1 +
 net/bluetooth/hci_event.c        | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..1cb8fd957148 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -927,6 +927,7 @@ extern struct mutex hci_cb_list_lock;
 	do {								\
 		hci_dev_clear_flag((hdev), HCI_LE_SCAN);		\
 		hci_dev_clear_flag((hdev), HCI_LE_ADV);			\
+		hci_dev_clear_flag((hdev), HCI_LE_ADV_0);		\
 		hci_dev_clear_flag((hdev), HCI_LL_RPA_RESOLUTION);	\
 		hci_dev_clear_flag((hdev), HCI_PERIODIC_INQ);		\
 		hci_dev_clear_flag((hdev), HCI_QUALITY_REPORT);		\
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 31cbb4031b91..cfe85e6d7362 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1532,6 +1532,10 @@ static u8 hci_cc_le_remove_adv_set(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	/* The advertising set with handle 0x00 is not enabled anymore */
+	if (!*instance)
+		hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+
 	err = hci_remove_adv_instance(hdev, *instance);
 	if (!err)
 		mgmt_advertising_removed(hci_skb_sk(hdev->sent_cmd), hdev,
@@ -1559,6 +1563,8 @@ static u8 hci_cc_le_clear_adv_sets(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+
 	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
 		u8 instance = adv->instance;
 

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

