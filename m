Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736507;
	b=1eKyeb5+igrN4Ii01EiV6ut3s797tjwNl3N6LOQz96JxkTAy8FNqgPfIl7l2jxeI12E8
	 Czi8BeRdQ2G7D65j09p+BrScxKmp8p8i7BNob1ag6QMdQA5MTrAVMT9Som1rhSHzmDDsB
	 RE47qeNkYgmXvv4FJh4RxbXu/2VahUs8TZL7Ps9CuuqugoekHb/XEsommTQqTaVJrUGnH
	 qMTUiRsM6YO/ZArAS2XyAuKDvXOsSSp/itTVhvZ4RNdCoMDZgjAbkLuVWcIyMvznvtS18
	 W1Tg2rYElFhVZghtOM1u7rwXnyQzc0bPIgMSZ2Fprs+I8RpLdtHtmE7dpkHx6c/oZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bjWj2kiFaR75PGy0gXeys0vt4BO3iA++ZM7Dw7mpSHU=;
	b=p3VILVfl2g88k/dXAbgfm8mUmZFJRowBcWt3LHpzPLhmWlvyDpZQMAuoVYGE1Mxe5JnV
	 Uj+W5sqKdlctrU8/W44I7vNpvNVTXOtWojxt0oOOVlyWiGOf3tCtj+QHcKvTZpL2iloNl
	 850ftNLloqhmkt56GGm+JseNxvzbvCFR8+6lxRv2yZp0E3TynhDI10+EhE50Yn3MA0b35
	 ct/4NrG09vFmo9gHPgGflikhiqrrXEkE/wskP4TXpuAzwEl0t2FjxPhhZijTa3GMyR4z6
	 EnoAIUDqhZ51wl1eNS1TsvszH/NVuLtieIc0gJFHCiSuSpUbPsyq7KxLPCt0TjLORow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=PwVDgxdE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D37606A680
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D37606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=PwVDgxdE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so4103395e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736505; x=1797341305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjWj2kiFaR75PGy0gXeys0vt4BO3iA++ZM7Dw7mpSHU=;
        b=PwVDgxdE5NtkI6EXutC5DxFtIO6ojyuDzCLzpGmApZeWrxnr6loJYqm283eJ+uuu8b
         VacSZsYWPTR29wz9X0D/CNAvuTV8caYktUVVKvqIU4CJanlOLXvW3Awr13v6c8iNHLN9
         2csNX3OWKEHjaZtrXlx7XtIw2wtRmAnY+pilQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736505; x=1797341305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bjWj2kiFaR75PGy0gXeys0vt4BO3iA++ZM7Dw7mpSHU=;
        b=rIfLRtSTeboDOodD10uhjowGjwMBuPCvwRtx2lBDC+howEM6c43W38PTtqHh2c9l99
         VpTlXiHxivARnUdDZ3UOHzKS2tTmv+LsGe9ibljrQgZNCG4qYgxZYbOrDMTjW4yo5SrH
         z5XwvbKYC8ySC6scMgzfzMmBqWYIRWgUfj3UD2esDXuCRcdSIZS7llVRc2z9qu+awnaj
         Z2wum3aW2LKkLKlqbDDuSrlCSgUnhDUpqDyFIIxOjKkJ/p3BjnXvYJNY68js1qGEO8q9
         qFhFMG0G3eUMdC2bKWxD0lwTdgSV5y0oNidzfOFgsDugCoeTEKXtmnyv4vUR/jHVbByH
         ZPmw==
X-Gm-Message-State: APuU4Z8tLTzrshbeRUoT7EoCSS4HotFXJsfZDqSZZKUIgaUYF+SERqe2
	v4IpPnKYgFE3oh/wTH6a+tIXPMc6isQUAbKskIaunFznATitrimb8D2DuBYJznZrlf4v/J4SjQz
	DH+tDyoE=
X-Gm-Gg: AZFdTZca0/9pnU/ZpqhjEHjelFiq61BtoalGC3YLZxgScsG9sgtEnTtDvDEZvhRIODY
	aRaLRWK9pnWoeVJ4ppIrVdwBph6ftPF08n6FV8Qb+2EdHs0tF/DVl7oJP0wpT2FeBggPvVtu1zt
	M7Olz+NxxL/khd2o7zpXNlTDCwdbIswHjwP3LxBx6kIQWpvO5IgQZ4+oxTNx+efTxgcm02/0KPy
	SJtFzfjRvenwNOEDygf4phuxw6Kcjy6+vBcUTPYdAWLl0CUGZ3rIZiKrmzZxt6CwZddIwz6egeP
	T+zPKdy4CRgsSX7QC37kJnLwJrDs8XpiQH2u6BBGn8N9DeHQ9c2r7e2VfNpw3jQNVfYZwyPfKBN
	6fLVWgUxkrh4BCEKFdrt11t1DFYl9q48gt2MaX0g4POrqbxYDjHegxX3ZaDkhNfZuSpCak4etxC
	1rwoH4TsaR88P44alq8bp8H6Uc8dwYVcBt/j7uBZOErDWgow9n+AsKC3PrlVm3jkW0hxeXru0N7
	wRGOA4M3rmj6uqPVhYWMGFI7m7BeZS/p6zZHJwkmstByWx4cNcDHuj7dxxJo+rmeYwBAlMNgAq8
	y6ApGcxCZs4Us8ZMl0FV4bQZOCGnwxIpxS2M3yUSU/nqtRz08+iWAmPUBDHyfLJnpg==
X-Received: by 2002:a05:600c:620f:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bbeb6ec2f5mr271229405e9.2.1796736505126;
        Tue, 08 Dec 2026 05:28:25 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:24 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 3/9] device: Don't override the ATT MTU over BR/EDR
Date: Tue,  8 Dec 2026 14:27:58 +0100
Message-ID: <20261208132804.1892773-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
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

device_attach_att() sets the ATT_MTU of a BR/EDR channel to our incoming
L2CAP MTU, as g_attrib_new() did before commit 9d09a446ace8 ("device:
Use bt_att instead of GAttrib"). The ATT_MTU is the smaller of the two
MTUs of the channel (Core Vol 3, Part G, 5.1.1), so when the remote's
incoming MTU is smaller, bluetoothd sends PDUs it can't take.

On the remote, paired over BR/EDR:

  btgatt-client -t bredr -d <address> -m 48
  [GATT client]# services

The discovery never completes, and bluetoothd logs:

  bt_att_chan_write() (chan 0x...) write failed: Message too long

bt_att already uses the smaller MTU: leave it.

Fixes: e758ebb6a144 ("src/device.c : Fix BREDR-ATT MTU issue")
Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/src/device.c b/src/device.c
index 720b4af69..288ae92fd 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6677,14 +6677,12 @@ bool device_attach_att(struct btd_device *dev, GIOChannel *io)
 	struct bt_att *att;
 	BtIOSecLevel sec_level;
 	uint16_t mtu;
-	uint16_t cid;
 	struct btd_gatt_database *database;
 	const bdaddr_t *dst;
 	char dstaddr[18];
 
 	bt_io_get(io, &gerr, BT_IO_OPT_SEC_LEVEL, &sec_level,
 						BT_IO_OPT_IMTU, &mtu,
-						BT_IO_OPT_CID, &cid,
 						BT_IO_OPT_INVALID);
 
 	if (gerr) {
@@ -6731,13 +6729,6 @@ bool device_attach_att(struct btd_device *dev, GIOChannel *io)
 		return false;
 	}
 
-	if (!bt_att_set_mtu(att, cid == BT_ATT_CID ? BT_ATT_DEFAULT_LE_MTU :
-							dev->att_mtu)) {
-		error("Unable to set ATT MTU");
-		bt_att_unref(att);
-		return false;
-	}
-
 	/* The fd is closed once the ATT instance is freed */
 	g_io_channel_set_close_on_unref(io, FALSE);
 
-- 
2.43.0

