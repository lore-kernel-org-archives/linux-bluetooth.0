Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743034;
	b=VIlpc2QDd4kUjp/UhObV7756cio+8Xv853IY2VQ2NGkH4npxPyndXQVap9jKpXyEvE2Z
	 Mg2m1VULzCF+8jikwcVWd57B35LK/NgPynTsAcktFzAX25KqW3Wfx8Q3MxkuvBzMPWjwG
	 pDKrwbG2tmkRCOzSB6Y0rVRgwm8li3aj+2KRkJW12VCuxdsJujtWreUUWYUEpD4pNoMoL
	 ua0iUFk4u6ue/M4X19UuDms+e2AGSYXbzCH/AaU2Iu8mT/TdGG3wg1o86cdAYxHiAcAXr
	 qDUrM8pk5V1kYASfyfMDE9K8H1latwTDmf64cIX+Dx125mrJ59OfSXySUJI8qj4PnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BgjPyxGypgJUsTsmUuOyVLGKygMSRsokEm7CZ+iZGJo=;
	b=bSJzDboeXbG2gM4/hjbxpNzfah3z15KoQ7jEPyQ7cs/pwDZ60PYcsuDHRCNRUwBq7Ss7
	 bmWd8BsFVsGYMJyJGeRzEqOhh1XFrs+bRbUblqiWCaHo56CUq5qYhpe8oOvKZas/aMmBk
	 jj864ybIFiJwQybBFpyeCLQK6IGs6urTFaVcnwG39mD2W/Ys74sKcmtzQjwydfeCxqJeE
	 kE3FUw10CCrhkSvGWheKJkaOOvPM5Ba0aOwNFqEMnSF97bylQRS/ws5+V85KKS8bG7jNb
	 38w/UrEv2/qDCC7CntUjDlO4m6tjt+L3PnDiPMD2gcn63v3pMj8n8F083VJAs4NwZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEp+ypCV;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7D1606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEp+ypCV
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-170135e43c7so1899759c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 07:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743034; x=1797347834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgjPyxGypgJUsTsmUuOyVLGKygMSRsokEm7CZ+iZGJo=;
        b=ZEp+ypCVVYjToU+aIlhG2XQWHZ3YQxpOyCuWRaRLnsCrfGrrYiEj4lxPIKWa6kBWjj
         DdYF5K2Z1EFt/GHT07X2d9VOGAlpSr+v7uZE0b0twZy5Ryts2lPPS1v71SyhpGEAd5fS
         U9mSiFHlAE9YEuTj+/527b9EDmOXAVDx59LLfT4fLSLLrfZ2TUQq6o/xvvFW+VqTBWof
         ebisDIKMpnJGpQuUKJdrGpQ+vj9pd2EZrI/xSQJS6Ra+x/Z/FsP79xzc2/D58NjoTREe
         Fhn/HZOYnzibanQlwJ2rakeokbR8O/o/EneME5q/nRLBSDBEnbRewtxMYe9He/Sb3UvN
         w8lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743034; x=1797347834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BgjPyxGypgJUsTsmUuOyVLGKygMSRsokEm7CZ+iZGJo=;
        b=S18NvSoLQ4p4EAAZgpk17Mvxs38DoRyMIRy13yVMUELkUq6g9bbQMTTZ8/lhNQrHyQ
         wQVKR5hOF0gcdqNw7SQR0wt65SCG1LMCm/uMACznO/hQrQTspNF+9k75famETH1tmc0A
         FuPuyWW0fauAOP2Ygcg7wlHvUOsNH/RCuq763AWuyMWLQowo8UXfDM2hc/STcAcbkGXR
         snD6LqGnvf4zLgZ5TAlhQtXUhd6DJM2hqTHNxFhwVvpS+pmd2LCcb2eAj0oxd0h5JpyR
         mYR/MfOKwS9ysARAprB4FfnF+IFFsfocGQt+pGeWmjaTLQRnem3g00eA4p7E+5mUQbiQ
         OycA==
X-Forwarded-Encrypted: i=1; AL+hErEwjK81Vf+BffLf277DEY4eTVu83oFCrTl/OlNEVVuq8jgzK9anAUC/hCJ461JiQhk9L4uiP09+cgV5XyqUnE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yaTeAe277PopXE2U66T0gSn+VXr8PYjbMk/H63jB9sztEXDVt
	toOf7HBT4V9AtbxvJjL3cAu0v+kmJvqFTe2OJmv4fV+Bpc2alvKUVhZV
X-Gm-Gg: AZFdTZeo/MeWanc+lDJTSlGAtHs1ueEbNxQWg0YvgId3H89kfPTjoPIGZYzl50Xnm3i
	wnQ0afxVC/xBHMFtbtsVzpVBOGv0JQQCkFU1H+PMxoVPE/zJmzIyn/RLyM0LkDLgZek5T4bVuHl
	cDO81JSZVOdSrrKUI4KjNfzJ+l5YdR/pE0wjEmGnIqMKt7WvjWA2VPOEjfqOcw1kFK+rCXKsxWP
	wxPhgdMUuiNKOVDgr2IKQOBrdIJMA3wFQlfXta88oTRYd1m8Pbz2HW3X4SS0nm4hL4QNATYK/+f
	dJ747Te/AB0VJ7tuG68fxh5q4hFvF3bOkhVGjXtK5YMfBM/hsS/R16F0bIskwyuY/kPlWtj7mwW
	m/DGDV5CJ0R3jzLfrY+Z1z/7XwAOnWe+6Zgea9dvS8ah0R/wUZbWqlB2JGTs8Cr0Cgv3MxIAIqn
	1nLcdZcLCjq5FoIx66r4TymI1yjiwAPPEgPB6ylMyymK0mL7S0Md7LJWMdzHL+Ctm6uSQ0ATsqz
	jxi+mgxt8Ezmo1sK6ZtMbxX5Rp+RN4LohOydyqoQCQIa1yb+Dsd9ooOC4SaevdtJMYHz0wLxVlF
	NhwvnwihNkX/WhbVKam0ff02w/wkkCdevf36SK/9QDzAOmroqpblFOrwZpL7OQ3ormV1wdSIhYd
	3Pvmfcb2t8JgryQ==
X-Received: by 2002:a05:7022:282:10b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b5d711d182mr13953164c88.38.1796743032221;
        Tue, 08 Dec 2026 07:17:12 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm44935767c88.7.2026.12.08.07.17.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 07:17:11 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: Fix PIN length stored for BR/EDR link keys
Date: Tue,  8 Dec 2026 23:16:06 +0800
Message-ID: <20261208151606.62341-3-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208151606.62341-1-enderaoelyther@gmail.com>
References: <20261208151606.62341-1-enderaoelyther@gmail.com>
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

Since commit cb6f3f7ace0e ("Bluetooth: Fix setting
conn->pending_sec_level value from link key"), hci_link_key_notify_evt()
passes conn->pin_length to conn_set_key() but leaves the pin_len
argument to hci_add_link_key() hardcoded to 0.

hci_link_key_request_evt() requires key->pin_len == 16 before using an
HCI_LK_COMBINATION key for BT_SECURITY_HIGH, so a legacy pairing with a
16-byte PIN cannot satisfy BT_SECURITY_HIGH on later connections
without re-pairing. MGMT_EV_NEW_LINK_KEY reports a PIN length of 0 to
userspace. On HCI_LK_CHANGED_COMBINATION, __hci_add_link_key() also
overwrites the existing key's pin_len with 0, and
hci_link_key_notify_evt() passes that 0 to conn_set_key(), dropping the
16-byte PIN status on the active connection.

On trees with commit c82b6357a546 ("Bluetooth: hci_event: Fix not using
key encryption size when its known"), hci_conn_key_enc_size() must stop
using key->pin_len before nonzero PIN lengths are restored.

Pass conn->pin_length to hci_add_link_key(). In __hci_add_link_key(),
preserve the existing key->pin_len across HCI_LK_CHANGED_COMBINATION,
matching how key->type is preserved, and clear key->pin_len whenever
the resulting key type is not HCI_LK_COMBINATION so SSP keys never
record a stale PIN length from an earlier attempt on the same
connection.

Fixes: cb6f3f7ace0e ("Bluetooth: Fix setting conn->pending_sec_level value from link key")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with hci_vhci and an emulated BR/EDR controller.
Older stable trees without commit c82b6357a546 ("Bluetooth: hci_event:
Fix not using key encryption size when its known") need only this patch.

AI assistance was used.

 net/bluetooth/hci_core.c  | 10 +++++++---
 net/bluetooth/hci_event.c |  3 +--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index c827e52ef807..7ecab3ef813d 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1372,12 +1372,16 @@ struct link_key *__hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 
 	bacpy(&key->bdaddr, bdaddr);
 	memcpy(key->val, val, HCI_LINK_KEY_SIZE);
-	key->pin_len = pin_len;
 
-	if (type == HCI_LK_CHANGED_COMBINATION)
+	if (type == HCI_LK_CHANGED_COMBINATION) {
 		key->type = old_key_type;
-	else
+	} else {
 		key->type = type;
+		key->pin_len = pin_len;
+	}
+
+	if (key->type != HCI_LK_COMBINATION)
+		key->pin_len = 0;
 
 	if (!old_key)
 		list_add_rcu(&key->list, &hdev->link_keys);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..8e1eb2321bfa 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -5325,7 +5325,6 @@ static void hci_link_key_notify_evt(struct hci_dev *hdev, void *data,
 	struct hci_conn *conn;
 	struct link_key *key;
 	bool persistent;
-	u8 pin_len = 0;
 
 	bt_dev_dbg(hdev, "");
 
@@ -5355,7 +5354,7 @@ static void hci_link_key_notify_evt(struct hci_dev *hdev, void *data,
 		goto unlock;
 
 	key = hci_add_link_key(hdev, conn, &ev->bdaddr, ev->link_key,
-			        ev->key_type, pin_len, &persistent);
+			       ev->key_type, conn->pin_length, &persistent);
 	if (!key)
 		goto unlock;
 
-- 
2.56.1

