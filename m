Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895641;
	b=TrdwiiF/19ELZtpHSp1kV5xTQrpTicE6UavJH583YO1XsFVWC8g/q5ScSps9KihKd1vT
	 Qz09/f+fSnqrngENZNUMTWKgF0mslgc/dXENAFMd9GIUrrPLj2Yfl5WLaK8j0ogQ8vdAF
	 ps1fE3uhzfNf0wCXPuj5F+1A5gSB5H9My+4oVHl0bcnrEMS2Y9hUUR6tL+1wOxiXPUGAc
	 qb/Xi7DywazPlQ30P2uiIx+kljL+H5u91CYIZcXW+IXxQSWPZXVAQF/a29JpgAcw2nNnY
	 OiqR6c+/CVPg96phgM2CO5YaB/nqp/l4RyMDNtiMHYgeO9w5d1W2kdACC2fS5IL3JUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w3FqKTpdsGqzA1wTDTBgxZCtFDcjTDhzNBZulgDLWaw=;
	b=VUmhdj39/oLMx+7PJfMlQoYUibrMAHWHX2Hi4tyyBVq5rF8Az9pFW9x/9AWBs0ktUlpF
	 3XNAvEctOyPavwBEGJgfHyXvofGNHA9UbLYp7fT7SMOaFQdbc7SmLGF7knnRUKQB5z4fH
	 ttwpbZb/8NmPtXiNHuL7cu7p0jtsPv49sZ0KDAkzuTlQde94OcJtf+Mr0sEjnVFBwlN3e
	 BSt+k8IzH0pCm76Qt6jzK6VtfAf/f6r6c6CPQsE82LOYStdOHTEzs5rUt4UcGrDBhrXAI
	 0D9+ki2FPiRYURCsnSP3scPwI0I8KqAKe5utWATqOEgX57LXLfFs+bgPlZasDUoZ3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elmrvn9f;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5BE606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 13:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elmrvn9f
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso8211325f8f.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 02 Jan 2027 05:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895640; x=1799500440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3FqKTpdsGqzA1wTDTBgxZCtFDcjTDhzNBZulgDLWaw=;
        b=elmrvn9fmN9/md6QMTrcH9VT9cbS9k6loPjxTXiNtVJNxpf9xPSGbrGkNbp70s6M67
         I5CJ0YiCceEA8IPCdrXN6u+tKqmjywnmS2rklF2+zPmM+/UkB+iDq/SVQ9fF+PLFWWPs
         1Ir1fMS1Gbs6Yx+jnWYCk9RmD5mN30cCeXEhIPVlN2JbGCdRcNbWbwtVZRhF9hPJ1wfK
         sdayiSPrCHeqy9100817zd7NWRxcwjjqqra9pdpteSrHsjUg9ze4tszzpxXndot0M2vn
         BHPojd3DrIG7S1MM+32a0iuLazs4BjudeD3CF4COUJu2ieHjDkR18JKu0zvGzY8DszYY
         AwAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895640; x=1799500440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3FqKTpdsGqzA1wTDTBgxZCtFDcjTDhzNBZulgDLWaw=;
        b=0lV3OiGkVCSFBmeV5TOTEcxZzdFx8qZiPmjQK3GZmqhmz5yXRwBDN/FSeAMmsPHtaX
         bDTMBFkL43L6cMC0mvOHiB0cpZDcUUFhDKLNZDk2s0kvVAETWyZbmtTYql+W9DvL6Dr1
         DcpoR1eOT8Hu3E1lIrhVI0bXx2c9A5enVF6r1VSQWlQfdF23iO0S/vfVYWvILsKsvKFe
         ulZpWoVQExmwQzD5ZrSLTUsdK89Gru0oxnEP+n2CPg7VkAFSVsLsHIGCW4vK7g+ejOvp
         DoHg9B+1jDiwsHkzGErCsblJivN2N8Y2buLD+G0tEigsL0V67OrSGGvt/W10BQzueE1b
         1BuQ==
X-Gm-Message-State: AB4q+uFkj2013AcpaIFNdFhANh3GwSDMiZbE5ay0ak5RuP6OF16ivcsQ
	7gUjmfU0RFGw3NKjRGeBDdQLVPVxP+2w5Rdgfsj3mcgBkeiKuoUdDnGq
X-Gm-Gg: AZFdTZdJPGKuQ832K9xBVa5q09vV9be1Vz5mDZ2tClF7nY1Fd5p/BpUhgVjDDcTeYIi
	92c5Rj85viEYvP8Lb47KB7L5NwXQf9yxL4AyDQM4o1XDL4kFWLUXxZz4OSy4snb/XGXBLgqfmw/
	HseBqCOxYvYVSGybUWTZsfnx0IUvYlMtqgJ9dPxYPSWRv0cc04sWqPJ4Ekd9Vbmu1I0Lh5fQLVp
	eTVyEyO1RNNzhw0OY3s2wnCHFH+uqOptBvwSbQ4l9aA6W4wztdAtqONY4j9w3sDTJ9f1YGbaNoO
	496CS2wrBxZU2uRUn08IDqKJX1JSILSJxz/uEvfytZ4l4sWcAZhSCHxaDe5I6js+Kj0C31EE9uW
	XWYasC2BxWKpC5YLhVEzP1LwNMnxvw5hHcJt4JC49IaLON96pkZ/hXQlWqxxYw8B8yGinw0wYRx
	pKDzrbe3VI6GhUdtJ+j5WkFvIE8J1qFVfqBxvyV7aupEjfgo/vjz1TynSNRiPYKiJ0wA5iEr3rc
	jMZoA6MHC4uMBfL0fKt1Nw10ZDRkRpiPADvGK67wnot6UmooEkxQ25MRtZ5JdTf1uiQ3+H4taff
	lh0cdvHpt4bB33PPu+PsPTImWQdONHQ/MA6yRYHuRKQV8tWPv9eXZbFQlcvLzZBDBXQR6G+32/q
	KvNff2VHnzZgfToKJW5gqMRde5p44Ii8uwjvgTTdfTbPTmNckIq0i
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id ffacd0b85a97d-4f016544d5fmr57639010f8f.50.1798895639620;
        Sat, 02 Jan 2027 05:13:59 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm85685798f8f.30.2027.01.02.05.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:13:59 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2] Bluetooth: hci_core: Fix false LE tx timeout with shared buffers
Date: Sat,  2 Jan 2027 13:13:51 +0000
Message-ID: <20270102131351.2256506-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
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

If a controller has no dedicated LE buffers (le_pkts is 0), LE and ACL
links share acl_cnt, but __check_timeout() still goes by the last tx of
each link type. Once ACL traffic has used up acl_cnt, an LE link that
hasn't sent anything for 45 seconds looks stalled, even though the
controller is returning buffers all the time. Every run of the tx work
can then log:

  Bluetooth: hci0: link tx timeout

I get this up to 160 times per second on a CSR 4.0 dongle (0a12:0001)
when streaming A2DP with a game controller connected over LE. The link
isn't dropped, because hci_link_tx_to() only disconnects links with
outstanding packets, but the log fills up. It also happens the other way
round, with LE traffic using the buffers and an idle ACL link.

Log the timeout only when there is a stalled connection to disconnect.
This doesn't change which connections are disconnected, or when.

Tested with an emulated controller on /dev/vhci. The false timeouts are
gone with either link type busy and the other one idle. A link that
really stalls is still disconnected, even if the other link type keeps
using the shared buffers.

Also tested with the CSR dongle passed through to a QEMU guest, with
heavy ACL traffic and an idle LE link: about 29000 false timeouts in 75
seconds before this change, none after.

Fixes: 116523c8fac0 ("Bluetooth: hci_core: Fix not handling link timeouts propertly")
Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    v2: Keep the separate timestamps and only log links that have outstanding
        packets. v1 used one timestamp for the shared buffers, so a stalled
        link was never disconnected while the other link type was busy
        (found by Sashiko).
    v1: https://lore.kernel.org/linux-bluetooth/20261228182954.1452647-1-killallthehumans@gmail.com/

 net/bluetooth/hci_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..82265f047c4e 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3696,14 +3696,15 @@ static void hci_link_tx_to(struct hci_dev *hdev, __u8 type)
 	struct hci_conn_hash *h = &hdev->conn_hash;
 	struct hci_conn *c;
 
-	bt_dev_err(hdev, "link tx timeout");
-
 	hci_dev_lock(hdev);
 
-	/* Kill stalled connections */
+	/* Kill stalled connections. There may be none, as the buffers can also
+	 * be in use by another link type sharing them.
+	 */
 	list_for_each_entry(c, &h->list, list) {
 		if (c->type == type && c->sent) {
-			bt_dev_err(hdev, "killing stalled connection %pMR",
+			bt_dev_err(hdev,
+				   "link tx timeout, killing stalled connection %pMR",
 				   &c->dst);
 			hci_disconnect(c, HCI_ERROR_REMOTE_USER_TERM);
 		}

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.53.0

