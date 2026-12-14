Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269335;
	b=hNF9FkmuyOYT3UOAauwogu1SIEP+vQNrwmWsRfCVxmbBLzdWNVj6SBKW3zZ6hG33JqKT
	 kOpDAj8d9IPUpE9Hp67dL8qeWAAXm0Pt8x50R+3KETbgZsfWJiAEcEFj/I/h/5/eWr2Q3
	 IJlOn0mTo1IGc/u2TGHUWQPzm1W0f7G+Re+8MKEMI1I612oCXDelZBai2GHdGHyiZ92lI
	 YWgVlHxIPfsMlWmsFE6NTkVqTjFi+sEI6KkYHSwrtczA/eRC0a49JWRx57rTTiPODPvGS
	 +6clkRJ+jK11/t77nnhseTOUS3ZRyMsa6rqMtq+WO1NnRrjwObNASlMAOZjFp1kMASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=TNRcaxKjIfbL25hcXj1jNJzjCs2kFN7aJxrs2iz4tHr0rlVMPaCHVNKuQmvVUjVn7HTo
	 brhangpejuiJx4NxdPhFF3T+6dZR+t4iBoFdAxjVFH0l59F/63UoJdEpAG9h3of3RTIQ6
	 hq4piXzEyyiBxGLsXs9dYj75nOLRBEVO0G7rk2ZV5DfPF6/T7jSnN32TREQqivdMSRjWM
	 nY6Z/zqOsvaL4RsKWF1bgTbO+X8JLwmmW5PEsamLDxB1EJPEb2Se5bP1TVZd4BtH0VVtV
	 WVijMyc1youI9Xiitgj8Q8sF/UVfIntdcsdxa02NgdeLo9rpnWdg8kAT+pnU32lgLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogbq9f0l;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A0F606A334
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A0F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogbq9f0l
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2141726137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269334; x=1797874134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=ogbq9f0lwVllyx88MsMd33zwRgduhJASDQWBf0VpmStZDjxm/kHxtXzsJoBWS2c9HB
         WKsMzEaxpRASyOhLc1K/G7MJ8pWC5RFIt5LMzbWHhr5qsl7c7Zy2YUkFVFo24vuVQTht
         qIIerrFKsbLUzqzkCL6zI+bz/rMtI44jihPxrxsBfcItj++1v/BiEDvJLcK+evp/kukF
         bs+j2GUa5X7FjLKgVTWHDgmVyw3KL1oM2PcmGJFvruD3+p6bzm4hsxi4QwhyG68jPX/q
         HFmDNMpZVxaJxZ3NwdrFkVRAHKJSE3rs3v64EWA+4a/5G99DtdbVuPGhw4hIizIoTSLm
         Gwlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269334; x=1797874134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=O+a6dR2VykbqtuCqz8PxJJ5yyS3PFZu2SzyNq77ax/TFE0+RSQrIATZgKBYbB6oS/2
         HSQXU2UEQTK4iMGGWGbRJSNghRD8oM21NDgwE7y2cWnjY80xlEWxHHaSUW2SOXOXlo8x
         GuStGxlLmAMhsgx03NjhTDO0zI/2sl6G+EJmrem3Q3BLYhGfmOyN25YEas9ZSI3zMTjp
         kfZHaZH3QCCNFaWjOHXnzrTnFaosQv0noXt3BgAHPmKRVetdy9aOJNI1Gh9E3HAPaY3t
         LejO31pqUGICKO2bVZUzoCu6HUkRT7eRkTdZ3jz7Wn8fJ51n6e+whpIZGhG/s2+6tfcB
         7Lzg==
X-Gm-Message-State: AB4q+uFNB5uk1OMoHGRds7qQupE/ivQfWNXzHq+2Lyfx+ueWL1JGjf9M
	d1jsQdQBl9n2efowciSjw9qnHPSUoOPA00jBbyz8fZ02szFyt0Re1FlUxbR3jMVm
X-Gm-Gg: AZFdTZc4q8ZkX4DkCKchhfku+9KBt0cZiuWBiMrXzyMh6amFlrPnWD6Ws6G1FKUj1qq
	krBKRbqn4nbhMdq0OKg8sg5H/4n/CLpdR7Bw6LoMYsnJDP6w8oKjfALhl2nxN2QhsggDIN0OVqN
	boeVT/uqNXYk1TVpgEbEOTIaLnGrO7jshicQvjr2k37FdpWGATAHhGvQ0ju8hhWo6+BkJTluAo7
	CT5S4QbrwjxFhlKmIM4lKebbGBgPCt+TS/ElJbuXS1xBnEiRiK/diou7Wb2zJsZXPXzQRGgNhhi
	TpPZ+No4OSAR/L+yS6iE1LnM31EDciVnXkA/XA13coh8NVx50ZWhPkmMHht6QySv1eymHsgEFnX
	3iLv4i3XfYE7zbquxeOpTvKOqmGSAJC2wu+fnNe8THaKfxa7JFyGsDhJcHWZdzIaboZOopJPFkv
	91slBN3eXao0e+3uXcUJMFqbl2A/akyzr036f6TGvB/xkzo9ziUa/5uqDL7OS1oDdap5wKYScWZ
	5kxbD3LL5gLAuxswldZfgXDsLO7saSS7AnDhFkzmydWnDpD6mBWiL3Z4BMnd3LTSxcFLxFSflqX
	Jvlii1vpxhpwjoOg7pqBSNu8PT0VCyjZBjwX/KOn5tkIupYNZPRFq1Q0ofU2nbbAKCfOAH+5HHQ
	NZOfF89YY5jYvgLlJLJYFxJBt2HuWfjdRvV3qw443MjPitsurX3CJdcM=
X-Received: by 2002:a05:6102:580d:b0:7db:2005:4c17 with SMTP id ada2fe7eead31-7db8e1a6419mr4060733137.31.1797269333998;
        Mon, 14 Dec 2026 09:28:53 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm2273169241.5.2026.12.14.09.28.53
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Mon, 14 Dec 2026 12:28:41 -0500
Message-ID: <20261214172842.1053796-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214172842.1053796-1-luiz.dentz@gmail.com>
References: <20261214172842.1053796-1-luiz.dentz@gmail.com>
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

When a BIS of a synchronized BIG is accepted, iso_conn_ready() copies the
QoS of the listening socket over the one of the hci_conn, discarding the
receive parameters set from the LE BIG Sync Established event. The socket
then reports the SDU the listener was configured with, or 0, rather than
the Max_PDU of the BIS, e.g. 0 instead of 120 for a 48_4_2 broadcast, so
userspace sizes its reads wrongly.

Keep the receive QoS of the BIS once synchronized to the BIG.

Fixes: 0a766a0affb5 ("Bluetooth: ISO: Fix getpeername not returning sockaddr_iso_bc fields")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/iso.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1ce321c9afa7 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2605,7 +2605,16 @@ static void iso_conn_ready(struct iso_conn *conn)
 		}
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
+			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
+
+			/* Keep the parameters of the BIS reported by the
+			 * controller once synchronized to the BIG.
+			 */
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+				iso_pi(sk)->qos.bcast.in = in;
+
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
 			iso_pi(sk)->bc_num_bis = iso_pi(parent)->bc_num_bis;
-- 
2.56.1

