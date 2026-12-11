Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015865;
	b=xbBorOFiGo4S+hTTvYNWk3ep16Lhuf0w6KjmyWKeegAyuTrEYe0NyTyUtMshQdz+qLSx
	 CX9TZ6NFWkOs5OlVKJoOLPkx6WSAh2lo2jOFxktSetcUFC14/AmvUIbBhmRcthpaP0Qhz
	 QlDFkhdnqogRah7pkEFowb36UL1mP22CI++9xq6oPlVPtzxamquSgavYY6O4txmSuWR/1
	 5CRniJJM73/mu1gkB7U3C6qR/7CJfBhgXCzGW+yl1r/8Ixxs47EWYwhRuB49G4ZfLxeBv
	 B0pMiTDbbGWf/ZMdbnqUFcZ4/LQ58LxFyQobZszZFYOg1bU7RIkTsV0O/v2FBQNBKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e4GUDjE6Z/xQHaNieCJnhYkYF0Gx5+5vO+38gaVNBZ8=;
	b=PquLtnAA4OM6cEhaZBhm45zLJ/MZXjqYjFgYXbk+LVlq86CO+Z2k+g+mCHE3Q8HBhnTK
	 SBH4PtN5oRetiQIl40OXdtBX74hGaAtczX6THq4nZHL3TKYz9X9MlWcvUNp9DsKUqBV/S
	 FEAF9EKFGxqv683clmQYzPsn0M6nw/PI1Io2zZceo/yx9QXgGMx0Y+qVxlfG6cAmTuAvQ
	 xkp1rFbknmBv/v19QkMdrPWCuEh0F50vtrAvCRWeSDAskCUDr0KuMLInKKWpc5PmwUDLm
	 f+EK79k7azBULXf7LvGuZQFmEEaqKMjB5GulQ1srfw0v3jpeZ5yLnorzx+ymSY11Itw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjWDaikH;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8530C606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 19:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8530C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjWDaikH
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9905d61449cso312837241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015864; x=1797620664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e4GUDjE6Z/xQHaNieCJnhYkYF0Gx5+5vO+38gaVNBZ8=;
        b=PjWDaikHJPEsmuqckPuUtRIqTFyuDwoDiFbsYZaogl0rTG1idPcpOyaRMI8JNN8ovD
         5XY5yP1OzHKgzUPNNWA5G8HXRx7OCmzFo+QRYgqKJg5jk06XVax/Jhz+8e4lMqrfwtrQ
         XmYh+8DM0ZaedqujjNcYVwvIxOPvZd/KYjWa8opdjXBktQofJKzoRg/b3ki/NHawL1Dy
         VGGDO67VUu86KbuAAW9dWb8IlMJrxqs+/nkSxG9P+ktegKZGphUto4C+Ds7Wu79OlYvC
         1Q4Z3xn3M4I3+V+GgbqtGxmlrGbunttBU8HBCDKkKeLb2JFxArMF0tnLf3a4x9X04kQN
         JUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015864; x=1797620664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e4GUDjE6Z/xQHaNieCJnhYkYF0Gx5+5vO+38gaVNBZ8=;
        b=QKjgCYUuJifZ7/Rjhppn7gLoH0TiSBD/JqodbFigNfeXTYKo3FApr04IwhQ/Cg0aBO
         qdB5iGnzJ1zzo2EGAC1LV8t/t3TRBnjl5wLA0199XzzczBGYO3r+a19Ekksi5/viXEi7
         BSKx89XaGGTk/46OLl6xdBD+bQipirDOOQJ9j/BsVoC63fPWzFxDo6v8yIPmZGG26z9b
         Lv63H6BNVltYz36JgXPskjRtv8hhtzLb0LHLnMeg9Kgk0ClmzrFhul+QsT5WiN6G1Pfc
         pEQGdmWbtOQRPwbpdlOf/0xLSWbUR7jbK7aoq3FQzfKmM+dLeq4kekOim4SwZzvkU5vq
         5vBA==
X-Gm-Message-State: AB4q+uHVFZHhbl3tWdfUYEcF9AI4cNAuHs+RpcPylH/M9K7oM6pSQb3w
	lEIrfYjBHLLxpzXamVfy7Qzy6fWI5YdJqY/8WFNwjGL3fQ6jvYlN3CKjsEoXu3UN
X-Gm-Gg: AZFdTZefvGiHumltpNEdJkroNcrLkXIfLhP4Bcee2/IPcH4SagpEpVvfeGA9kISmrq5
	53OsTteV6tvWqofPG3QyzsQKrdlV2U3gIsA89nZPsjM82B3EHmL7OOD4eCOCRzPlFGcLDyVH/wD
	7+2lp8xyZSP8vyqOkOaPo2EO1JFwEVSCon+FPnHgzxmljtgPCuQE5KcZ9p6W19p3AdduA12/RKb
	XgHloke2HDypoh6uL5Gng11LI8GjmZxYc+BoF/3GF8eFFrJxjIOt6ZtLfkBfJDU1PkZmbSDHjKI
	0Bx5Jik2M30JjpJKw1zcYFS+XLKZQE2mb4LYyoA1xZETX7jCtwwaGeEM7MeN/HI/NW7G248XJaS
	72232JRiWoKgK2LTqp+nOjAOrpbUbLNZAxJx+YAAFNnJyLg6Nnbx/3Dg89ExxpxLrAZwcoIREev
	czvdJfO830nakqf2DNsSsTn+RzZSkkh3LO6q8EA0NG4KUQJFO2RGYzv9h+Llx1RioGIXpFYjPAB
	oFpEwGHkdsssxdDozsx1v/iB478OgCjuWPuOBrj+cqf/lZ/gzpN+/HqE9csRsC3ZVnKlpAxyifi
	Oc2pDSnaI2e9bNa1M5uzNjm+TQK4yPTLsIwp3AZSwOsbvXZ2SETpiB/8Rv4hyX8+m2TNg9l4r/k
	szeU4u2/LtKvw1iodcwlXfSaTukvAdaVzCgvhDJYVKBXLjtkfxzozgCg=
X-Received: by 2002:a05:6102:5814:b0:7db:19e5:ca04 with SMTP id ada2fe7eead31-7db72ef2327mr2507820137.1.1797015864311;
        Fri, 11 Dec 2026 11:04:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b798sm1405535137.3.2026.12.11.11.04.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:04:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v9 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Fri, 11 Dec 2026 14:04:11 -0500
Message-ID: <20261211190413.7250-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211190413.7250-1-luiz.dentz@gmail.com>
References: <20261211190413.7250-1-luiz.dentz@gmail.com>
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
 

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

