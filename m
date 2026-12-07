Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652629;
	b=rBiHSkvWFk0GpRInRzB1iELfABiKmeXWqjcMc1ISQF3Rej4WZN+ld1hs64pDdpNojUHz
	 Wh1qKdpR++wileORkmwJk8qud4jw/86R2Hng+zPj6TnGN6PjugDUwq2nvIl3DjvbPot52
	 N0C/nrwF0lsOCqKaZDjTSAGbmkLpZTqt86BaDGGuw5+yxq5X30r7OBVpE9bou2TrAWmg9
	 lPjCB9F4ZeIoex80R5x+sZrq7eh00Fy29K4DGtk2JwNSfntd4Bd0GKRZvOCkYl5DfqDha
	 mjCle23hPsiJOyUY20wgPSlZJAebCF1R64ZD0cxH+BFQK3Y8huCq1nXXU/mrQ6dnvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wfS+TX/ERNpu5nWE3Z3/XjPPrxlfRqab38UGhspwQeo=;
	b=gURbJi3RGoU222k7Zn1qSA2qTSbemDz4oQnqL+9DjKuwnTdB0bmH8H5qhb4Ci8sk/ZJ5
	 FZstv76gNV5nwUypaSlkNbx/8CbOyfy9hhmXcVr396R2nDXt+PGUbWw+fUuHkyi3Lnu7z
	 2oiqq3Dhx+2Vioqi8q0dZCg6IC0IYBnfWfCDbbdSVwqbfUoLeXDcw2D9suGXs/J+Da3Ky
	 bmnf+4WvfSMYgG3nTKnSD5OiJ3999r+cX8LBlQETUnROKFECocoXnoYAOSYF4petvnE7Q
	 BZ2/Drp+PYrmTss1TiwZDLF+V+NPcyP4l9JYvEhNTL0IpcyhO11NzrzKSwTQENzP34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9ojmnR7;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43222606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43222606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9ojmnR7
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so283147f8f.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652628; x=1797257428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfS+TX/ERNpu5nWE3Z3/XjPPrxlfRqab38UGhspwQeo=;
        b=n9ojmnR7fs5efDumhmGvxDqJ7qAHdOKgEwjwbULIjknkqA+GABLF60G8dk9Qh3yp6h
         8yKXOB29COoyo4wYA1fFegp05YadGX0vWOVfKeOnn+CsRARCNb/dcB2vyOtiLp9WuSnK
         naLr2piaAvlR+78eZEwGRKodhM9Bw7yOpcQxlpgshqCsUlLrAT4AgIy2wsgscd/y0e0g
         9g6KdPiRIkMZLHBK3uzbCkLd74guKjozXOH8F4icmSdBxSpXgFwFbWuxLdICRzwWwxzU
         6KG3808y1N6N2QtJmeTNXCjthQgBwzth+wMEkMIiHCialyz8xJ2IIRvq74jJBenE0Bpj
         WTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652628; x=1797257428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfS+TX/ERNpu5nWE3Z3/XjPPrxlfRqab38UGhspwQeo=;
        b=QNf5sseMHs2K+xINovG3YsUvsLnVtLbrfniKyHRhVOxp6GrRO6r2VM0FrKiS9Vyevd
         veMFCF9XSKYcghyiFTq/Wpxd32XOrCCDhP616AE466zNhhTKMArLbfCx/YIS4iiC2+Cd
         EHswqGcz4a4/IKqTlVcq6a8DmCSHI0r4k/XWaA3yh7mdQrsvxPtaIp4Nw2J4P7/IXnvt
         tOxb2iWP36CdyMdpFWKhHrXKscoyIAqaflzGcGfZqrdu19iyv4CWorfshudf5Y+nR97O
         CD5S0tDqo83KzqMAZ12ix9Bb3RGHo1jMvTtm6sUuVCIG4XhlUwXuFjI1aEGFOyN+qJuu
         jrZQ==
X-Gm-Message-State: AB4q+uHRvDd2ukyJOe85kxD21YaIFeuWByb1neFw1m2kip2S8uQu8YeX
	lXiXgXAwVXUwsqELOS+0cuHpDBukg2/wqsCwb3PPdEPPXNe52IH9KOm2WwnONwlw
X-Gm-Gg: AZFdTZcBUOjlcw2T3VAuGhQ7ZA6i/qHm89r/Lbp4cBKK06Ym9QQltP6Uk2wOKWooyQx
	uA3D2J28SyqzsfWP7C5Ih3mMfvPUXjYw+w4VuWjiqvSjbJRQVz0h0V0/vzRQR/Zk3bISiC7LmuG
	Oz+YS0CCMx3Qxvp3N0BR4LqcvDqVcEGrJH87RwqJMZqc1YlHKNP8CxBuw1M+yvc4FpIwCFCSVG2
	Sm+p8SnmIy+rK1N2uPh1eQxAVinoE9qN7Q472FJZ4ZRzoxkLd/39lPyE1zLAQhvxBYvLE4qnT2m
	vN1PWIw2WvYLkAE+QDnCDJw2MZ2C6HDf3D/ul4pREVRQF3D4aKTW4WoxKtM3ABVHzXz/AWqbUYx
	xN/p+FgBBwSd4Qt7fAZHvqUDr0x+QKDOpbNx8Iwz0qzvo0w/P1QWiB+OIJ2QliJBDKkLhBGvcQ7
	l8eS5L2gcnzwrQURfd0+3aSwtKbErZAoWvXsMlINB4Lhy8XOJnBuBdjx/EH2Be9cz5Jab2mT2Z+
	oqeBJMWzer7Eoj2bgZlWOUUZLjyT/xxfi/H+vJ9OJk10zQEcM/04MObeMWuMpqIlXy15OSckyiF
	qQaOK9E2iRa62BCmCJIfoOdxlrpgCHNoEg5TH9IhZRtUa+IOp8E=
X-Received: by 2002:a05:6000:4202:b0:4a5:d259:4c57 with SMTP id ffacd0b85a97d-4d4290949bcmr17491803f8f.2.1796652627455;
        Mon, 07 Dec 2026 06:10:27 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm25668072f8f.47.2026.12.07.06.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:10:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 3/6] Bluetooth: hci_event: Keep a periodic instance after its timeout
Date: Mon,  7 Dec 2026 15:10:07 +0100
Message-ID: <20261207141011.388219-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141011.388219-1-rolandschober1968@gmail.com>
References: <20261207141011.388219-1-rolandschober1968@gmail.com>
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

An advertising instance can have a timeout, which the controller is
given as the duration of the advertising set. When it ends, the
controller sends LE Advertising Set Terminated and the instance is
freed.

The controller only ends the advertising of the set, though: the set
stays, and periodic advertising on it goes on until the host disables
it. With the instance freed nothing stops that train any more, the
set cannot be removed or cleared while it runs, and a BIG which uses
the instance loses it.

Keep an instance with periodic advertising instead: its train, and a
BIG on it, go on and can be stopped as before, with Remove Advertising
or by closing the BIG. The instance is marked as expired, so that
resuming advertising after a pause, or anything else which enables
advertising again by itself, does not start its advertising for
another timeout. It is no longer the current instance either, as it
would not be after being freed: what refreshes the current instance
would otherwise set the parameters of a set whose train runs. Adding
the instance again, or Add Extended Advertising Data for it once its
data is set, clears the mark, and so does a BIG which takes the
instance.

No Advertising Removed is sent for a kept instance. Over MGMT alone an
instance is not periodic before the commands which follow in this
series; today this is an instance which a BIG shares with MGMT.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_core.c         |  1 +
 net/bluetooth/hci_event.c        | 20 +++++++++++++++++---
 net/bluetooth/hci_sync.c         |  8 ++++++--
 net/bluetooth/mgmt.c             | 10 ++++++++++
 5 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 457feaa7826f..a1354b8d86a5 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -244,6 +244,7 @@ struct adv_info {
 	bool	pending;
 	bool	periodic;
 	bool	periodic_enabled;
+	bool	expired;
 	__u8	mesh;
 	__u8	instance;
 	__u8	handle;
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..2b0c4c213be9 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1844,6 +1844,7 @@ struct adv_info *hci_add_adv_instance(struct hci_dev *hdev, u8 instance,
 
 	adv = hci_find_adv_instance(hdev, instance);
 	if (adv) {
+		adv->expired = false;
 		memset(adv->adv_data, 0, sizeof(adv->adv_data));
 		memset(adv->scan_rsp_data, 0, sizeof(adv->scan_rsp_data));
 		memset(adv->per_adv_data, 0, sizeof(adv->per_adv_data));
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index af32e0ae9802..f5d8e267acb7 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6715,10 +6715,24 @@ static void hci_le_ext_adv_term_evt(struct hci_dev *hdev, void *data,
 		if (!adv)
 			goto unlock;
 
-		/* Remove advertising as it has been terminated */
 		instance = adv->instance;
-		hci_free_adv_instance(hdev, adv);
-		mgmt_advertising_removed(NULL, hdev, instance);
+
+		if (adv->periodic) {
+			/* The controller only ends the advertising of the set:
+			 * its periodic advertising goes on, and a BIG with it.
+			 * Keep the instance, so that both can still be stopped,
+			 * and mark it so that it is not advertised again by
+			 * itself.
+			 */
+			adv->enabled = false;
+			adv->expired = true;
+			if (hdev->cur_adv_instance == instance)
+				hdev->cur_adv_instance = 0x00;
+		} else {
+			/* Remove advertising as it has been terminated */
+			hci_free_adv_instance(hdev, adv);
+			mgmt_advertising_removed(NULL, hdev, instance);
+		}
 
 		list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
 			if (adv->enabled)
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index f1fcd695bebd..50136198fca2 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1759,8 +1759,11 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 			hci_dev_unlock(hdev);
 			return -EINVAL;
 		}
-		/* If already enabled there is nothing to do */
-		if (adv->enabled) {
+		/* If already enabled there is nothing to do, and an instance
+		 * whose advertising has timed out stays as it is until it is
+		 * added again.
+		 */
+		if (adv->enabled || adv->expired) {
 			hci_dev_unlock(hdev);
 			return 0;
 		}
@@ -2063,6 +2066,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 
 			/* Turn it into periodic advertising */
 			adv->periodic = true;
+			adv->expired = false;
 			adv->per_adv_data_len = data_len;
 			if (data)
 				memcpy(adv->per_adv_data, data, data_len);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 7f50f81629cf..692383d785c7 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9655,6 +9655,7 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
 	u8 instance = PTR_UINT(cmd->user_data);
+	struct adv_info *adv;
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9666,6 +9667,15 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 		if (err)
 			return err;
 
+		/* The command also advertises again an instance whose
+		 * advertising has timed out.
+		 */
+		hci_dev_lock(hdev);
+		adv = hci_find_adv_instance(hdev, cp->instance);
+		if (adv)
+			adv->expired = false;
+		hci_dev_unlock(hdev);
+
 		return hci_enable_ext_advertising_sync(hdev, cp->instance);
 	}
 
-- 
2.47.3

