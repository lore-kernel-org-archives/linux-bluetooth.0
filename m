Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898877;
	b=33VQhQwAhQuKgsIZcpN/SC1Kq4KQHa2MLujSHqxUK5Oaa+ln1SlrNu88XRQ2q4t3xcHd
	 eFLF9E6MGEvy9LwuNzkq4KdGhk6xq9M5soSC2G/GXAv+zLjbzsygJ0Hr30iW+RgHivMSV
	 uDQoinga8BVxYnbTFBTsqRvAgkRojZkfsjs9WCAllxCwHpf3/Jfdpht4CZ/ZHM7lAaSzG
	 XfWu1UhP4rZVNzHOFPYNGIM+5KF6UADZCPtZGMqHeUioqL1J0eg8dlAqC8qy+FYnAKJFC
	 hw6HR6fU2FcFcFSYKAVGrvwOn7E/byZz1ep43MkFD9ciV5zog9XC3AaYPaJScLrELgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898877;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RBRjwXtf38R/cjIIF1gvQggesF7W3CzEKeP9rjq4SRU=;
	b=ufdzgBcucQf/ugEyOER47R7Bg4j5rptJD9qpSICgXKNlmMea1qb56T38D2i8gI4agFCb
	 aCNdNhoEv/kaeqreVbAaDzTyW8o1VbOaswkj/wnK8PDANd0CzBvFzt8NnWrYq4yeIPkAy
	 W+j5TGw4cueUvB87Qlxbo11KxVKswu3o0Jo7ycf/XbtjbNm0xnd6XuBTcN02pG/QNAL6N
	 /tZEd9NrmV0vA5Dus0OyrM0rwXEvJz4nZGC506SCyohIre7ROaDwStWz9ztqEsqGbGssN
	 nISacjeEF5I1ZmxhyPH3kHPCGW4JYXO5z0TVp+eFeEFPdBwWIVGwurv5eW7TJVnyB3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EBJMiP/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A915F606A31F;
	Sat,  2 Jan 2027 14:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBJMiP/+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798898877;
	b=212PdYDAWoAJaV6o+ii7Fy4xGiBoiRFSHmcxZujSSaW2FkN4mf5ftYxlBGlbLbp4fg+H
	 f5Kh5iihH0F6TgUQy8OyNECc8KXPfncCVIkiNO8R0AG9/Wc6iyKwDISKvKHH8VM4AeQYl
	 D3d6ABTOvzp37UkTJrojHdp/Oya2uebaGlp+/5xVxaINUlI3008mKF/92OGoWsQfZB44J
	 VXwkupE+XCAK96lzZM3TNY8W1vEcfE7HnliGLnMJzTubrUQBxtq8kvxfBcJ2U1dbSEuhs
	 rKi9qXy6ZZPnkII3Bjxsf+E38NDzDkjFpTviewNS529tpO9f/tlM7BFR7UrF6NtalNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798898877;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RBRjwXtf38R/cjIIF1gvQggesF7W3CzEKeP9rjq4SRU=;
	b=WnFHpq3sWgvP2JLzpH9fN/jMnv/JTjsBFUHi6pctxgkJr/7nRf+hoY1s8j5cyEJiseen
	 sqWV3f5zn+S7tZ8Z2uKYxXpdvqxfIAZg56At2caYHuGXXmV8IMEfYfWMfRqyXeyi2nT1m
	 1d+Yui0pWo2pD5uck00Nk9y0OZB4LjKs5KYifqvqygapqWcG+h+MJwh++PrIlQUhWphJ8
	 1u5r/zumejw1tybOT/9aekwirV59kj6HvZuf7LbGzXhJhN4uyJgUV6xBYPV55FUZVp+ib
	 P/sPvPZg+guC54yxIo/NqV51MZfVhNDzd7RiFWwYunPBAa8EsDx2Gjb8prFhfyzqQ3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA27D1F000C4;
	Sat,  2 Jan 2027 14:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898877;
	bh=RBRjwXtf38R/cjIIF1gvQggesF7W3CzEKeP9rjq4SRU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EBJMiP/+5xDhdkA/mt0GBft4mJ4Ki8rmbtCHdWZHrykQ8FLHVjCZgwl+NKmKyhDCg
	 flUZDstAlW6kw6Mkx0T1kRBFxVYXUtTNRDcCUpXrqpsyErSFgw4GLxuI/XUHFeW21Y
	 LQtyHCJAQdxW/lZAIKtYpgzviTjLph3obZWL7Lclm9J4RZ8wJ7o4PYrwxVRoPQqNI+
	 QMPkXEri8xYBd/kDeeXK92M+6Q4lfWnLmYwb+itqjZ1g+y86WimThBYPnN7ty2YMgP
	 ZhKQb/8Fq6+/0uclvep/AMjiBE0h7GMEw48Hs64OGmORXbJ1ZSotRBLeZ6Tg3O3AyU
	 OyYl2P68PQK7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C687595C1;
	Sat,  2 Jan 2027 14:07:56 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: [PATCH 0/2] Bluetooth: hci_sync: Cache scan response and EIR data
 after success
Date: Sat, 02 Jan 2027 22:07:48 +0800
Message-Id: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-0-98c36d86af92@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMBCE4Vcpe3YhCUrEVxEP6To16yGWbCpK6
 bsb9fgdZv6VDFVhdBpWqniq6aN0+N1AklO5gfXaTcGF6LwLPKcmmSd98dg4i7K9i7AkyeA0NVS
 2RQRmHOFjcAeMe3+k/jdX9Nmvdb78bct4h7RvgLbtA8ft1SWNAAAA
X-Change-ID: 20270102-patch-fix-bt-hci-sync-cache-after-success-7e17205eb418
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798898875; l=1387;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=zStNJqqL9s8iEpuIp8Y/737ALZnE2tGWc2NMB3yUMdk=;
 b=eaop6w4U7b/hHlJxI9M6rNsWSg6xgSfeFb52hqH++GMlfl1PwG4xysnY94KYrHmpmwvOKMShm
 hvQ4hQdW2VkDajxTK+h5c9w10WSq3Wz+JrB3hyjGR/YN6Nx08aR92s6
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com

Commit e3671e6b14ec ("Bluetooth: hci_sync: Cache legacy advertising data
after success") fixed hci_set_adv_data_sync() so that hdev->adv_data is
only updated after the controller accepts HCI_OP_LE_SET_ADV_DATA.

Two sibling functions in net/bluetooth/hci_sync.c still populate their
memcmp() caches before sending the HCI command:

  1. __hci_set_scan_rsp_data_sync() caches hdev->scan_rsp_data before
     HCI_OP_LE_SET_SCAN_RSP_DATA.
  2. hci_update_eir_sync() caches hdev->eir before HCI_OP_WRITE_EIR.

Fix both so retries after suspend cancellation or controller errors do
not hit the memcmp() fast path and leave stale data in the controller.

Notes:
- Prepared with assistance from an AI coding assistant; all code and
  analysis were reviewed manually.
- Verified with scripts/checkpatch.pl --strict; not compiled on a Linux
  build host or tested on physical Bluetooth hardware or mgmt-tester.

---
Pavee Zheng (2):
      Bluetooth: hci_sync: Cache legacy scan response data after success
      Bluetooth: hci_sync: Cache EIR data after success

 net/bluetooth/hci_sync.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20270102-patch-fix-bt-hci-sync-cache-after-success-7e17205eb418

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


