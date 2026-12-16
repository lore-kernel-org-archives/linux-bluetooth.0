Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417546;
	b=3xz2UOfn444M12A8e86Leb23yg4rV2vzS8MUSQAx7Vn3Fp/gzOrekFwbvULgCk+Rmyew
	 dm7Ta/22n4Z2Wcp9ndfWSTcXlolW+GXHThMu176EU5sWRa5qmzUOAj31VX4BXloWEgFQ7
	 EAfAFcCKciZVQjS4xuXWlsKDX5DIgckbi6MV8P0JxeuhjecdoMVBh9sd82OmohtH/hvh0
	 0PDRlYtFeHQrzWokMZdqRxVSwijl18suwOJiLdWQdwxVnh+jFy/RpnMRUPcZn15CnZoeG
	 yLv2AFmpcLHAuBJo+pazdtkDOql3kqN5V5zhc+fJ/BONNWYt7DizyBGYFNDTXU4a7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yt9CRR9EsS6q5nCYzF2XuO29NrTHxZw+AG2u5F2PYQE=;
	b=Ew8Fr3EfGvxjG2Yu5J83Z4cvar5mHXLUlDYkmbeGFErIBuhJuMT9XALKPnsfZzPIB6xV
	 lJslmm7NcLA8eDcMke1t4BTjlfHe+Pucf13Ive1V5TOpHJ1n1SQ+HPZeSf8GeZm5Q1/jr
	 myoUT5fVxjRbyULITsVp5+tPoDSmGVlEbKJL65Sl96MYHuQIDhZVdnWpWHuSv1vP9eDsv
	 PAFMTq0zD38PVxg+ZcrBvmZo/64fBeQlBaaZouuJj/YvbJHA93noPyKcbETbPn5ax1nCa
	 7xeJ4l2Oabb9ZamMhbKXvMENA1dkm+8TOh279feWbwF/mSUB6vXlIG6d2fy62Flt1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xI6m3Vgw;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66E360A2602
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 10:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66E360A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xI6m3Vgw
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2314621c88.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 02:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417544; x=1798022344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt9CRR9EsS6q5nCYzF2XuO29NrTHxZw+AG2u5F2PYQE=;
        b=xI6m3VgwUabcCYtnDC01/gYrQ4W3IVPPQxi64KoDEdwPnfKpZTyR7p7U81gZc/IFD5
         fRTdya7wK6ifsr5+jfM+ayqXDOFI5T98kUW1VnUp4SmonjrN3fKKf249Wwbqa/qAMqni
         dbTTu0/4hwmFRpHp9249bRTHVX8FeJCWyXitd1IQa9jXW4RtSJJqUrbIgszSkldqCZ97
         kONJIF8KQXBN3Dbgwk68MtmcVWHBteESq0c5PmKLg9zApI4vp00w374AFM8QEEv18h4O
         HvkTtqEtpk8cih+59TCpu5+0Rjsi+wuU6giXkIn79kOFLtvnCwj5xLRdocVPx62JQJpH
         I+SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417544; x=1798022344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yt9CRR9EsS6q5nCYzF2XuO29NrTHxZw+AG2u5F2PYQE=;
        b=0PVRcWi/obyQQKIZAJrciFTvQpUaPRZIUmbuywPNoBlx3NQWxQ2Vk9Bvp8jjq+IfHC
         iPTOq8dHhWx7bki3S19B3/+cO9zBqmowHFoaxgASooVRLRdQ17cree357CtLeFQ1hSlx
         F7sZ8RQ6/OjXkPY7FezifwLV7zZCuj9qpLXi48hY48WtX8OjOilT2AuEAA/8XZt4Pbe4
         OBsC6GG36C0ksZM4uEAz52c+lE1sKKbVL6z6KGqk3ZtgtPn7EtNjRAvTD0Oh9fO0nUJy
         ljLQ9Izo/NeGiSX7x1LE7SxVjBPRLeQGnl2ukt7kD7Dspb2qUc85Ta12/Hoex7KXxaN3
         DoyQ==
X-Gm-Message-State: AB4q+uEP9qf2ZE/5OwX0Xx+7Vfoh3+SGIliTOO8UfNeMDieZieTdgBAX
	tbWfF3/EeOL+Szt7quS7qI3/aIG3O2vVjpwfOOxMUUTA1+JUmPsQjunIpHbGsbuN
X-Gm-Gg: AZFdTZdh+zsKxqhiwQ6jAJjfrH/PDBVI86gLC376LLZOBCURmVkTurEdQ4RFziaKd7t
	s5dsoaimz0sOr75P0tm5rRDdeYwBeExzbMg+mJafTZ8CHTp7bxOISwwdoZ470In/uGaWzMg6sgb
	Z2eAp393ooS5BJDq3tYDZF93ZM86/k7UmHJv8jW7vv2zDzXrUzLTy8JNKnTBBgY0gmZhZ0xwjh6
	BOJZqXzknwvW74CnzkY2IFp524QLqVI7WhE4b8KzROMgZ8KgOpphnjUVM+a6chl5rN3hbcbUZ5v
	hNZq8lwwz/xOqnUskBKAQjTleGbbIWRWrrb+IFHTumqiA+IjFGGcqD/KwUblor7bfcr+o7ekXR7
	k85KzeVYfGFukS7qCESA+0HRArlfiISVt3WuW9tgql9oYxuqBkeBhi972bqjVhjPiPmzeygHJLe
	wxLwyjPx9e4p7ZYqk5j3gDH5kmI1nkS8BPVKM04Qq6HyfZ6zr6ToLIiYESuviMkI+HckF11OGKR
	jJJS5uSMbHnosxRfXHHrP3n4MNKAsWPZl1wBh8tGItMA7x52JTpRB9R00qZrF34g5J/0WRjoRac
	Vad/DVMIUKWVqalkrWDsvW079RB9B4Fj21Oe4mRfKnUZYCtJk1k7QnuUGRF4jhyro+zr9fN3tdg
	0JjMUZ/4ODg==
X-Received: by 2002:a05:701a:cc4a:10b0:1b6:2b65:a576 with SMTP id a92af1059eb24-1b8ebb08e90mr1837778c88.17.1797417543859;
        Wed, 16 Dec 2026 02:39:03 -0800 (PST)
Received: from Notebook35 (167-250-30-148.b3dns.com.br. [167.250.30.148])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm9645961c88.12.2026.12.16.02.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:39:03 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
Date: Wed, 16 Dec 2026 07:38:56 -0300
Message-ID: <20261216103857.52989-2-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216103857.52989-1-dfrancio@gmail.com>
References: <20261216103857.52989-1-dfrancio@gmail.com>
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

Add a quirk that makes ll_privacy_capable() return false for such
controllers, so that the resolving list and the related commands are
never used, mirroring what le_coded_capable() does for
HCI_QUIRK_BROKEN_LE_CODED.

Cc: stable@vger.kernel.org
Signed-off-by: Diego Francio <dfrancio@gmail.com>
---
 include/net/bluetooth/hci.h      | 8 ++++++++
 include/net/bluetooth/hci_core.h | 3 ++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 50ba26f77..a189f264d 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -392,6 +392,14 @@ enum {
 	 */
 	HCI_QUIRK_BROKEN_READ_PAGE_SCAN_TYPE,
 
+	/*
+	 * When this quirk is set, ll_privacy_capable() returns false even if the
+	 * controller reports LL Privacy support. Use it for controllers whose
+	 * firmware crashes, or does not resolve addresses, once the resolving
+	 * list is programmed.
+	 */
+	HCI_QUIRK_BROKEN_LL_PRIVACY,
+
 	__HCI_NUM_QUIRKS,
 };
 
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41070da03..c3acafaae 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2113,7 +2113,8 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 #define scan_coded(dev) (((dev)->le_tx_def_phys & HCI_LE_SET_PHY_CODED) || \
 			 ((dev)->le_rx_def_phys & HCI_LE_SET_PHY_CODED))
 
-#define ll_privacy_capable(dev) ((dev)->le_features[0] & HCI_LE_LL_PRIVACY)
+#define ll_privacy_capable(dev) (((dev)->le_features[0] & HCI_LE_LL_PRIVACY) && \
+				 !hci_test_quirk((dev), HCI_QUIRK_BROKEN_LL_PRIVACY))
 #define ll_privacy_enabled(dev) (le_enabled(dev) && ll_privacy_capable(dev))
 
 #define privacy_mode_capable(dev) (ll_privacy_capable(dev) && \
-- 
2.53.0

