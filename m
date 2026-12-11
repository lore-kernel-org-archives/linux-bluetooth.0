Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005883;
	b=UbNGk0SotXs2rDI/h8cNPTCeC21LHmcDthve622NvkbnL5GKq1TnmSU7Tcp/U5pGZNF9
	 Tpo9vNBc1n8nB5Fl8BVk88wp8xc90QAkZ3avNJCbV2sKGgMLaNAZmIxrFX17xCVG9R6yL
	 9h9ysOz1KnmiNt+yru1+HhfWvnGOQG8nDnCESiAnc7dlC+rx/d2F56WaGLSL1Tlfyq1Jr
	 jz/37Wzw3f5A9ttUO8tMye/n4bjofXgobx+uBgQtOrKLF6bbhcOeSGLeXSln8j8AKznHf
	 uimQk0fUChvK1X9vpcL2n4TUg9so8VB8Eq/qlsDMFavWMX2ssbjR6tNFvp/jjJZp7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
	b=ieWPcLOKG6piMceQE/ALBRJi7OP98R71wWfpHJqTO5XkpNxcdIB9fzUbzKmGamlf0PmN
	 Z7wGYYG4BedPAKZjYGNJ5LjGJ4QuTRpvto7bPpe6yRVH7iXEZWEjZS5/I71m+H+NnZHCT
	 oKuzzh29OP62zZCF0VTc2FWRMPNJO6xvRBZ1AgA7el41LFXhJUKGfCF6Omk5tiEKood6k
	 LKurZPetskhNGC14fCUuj9k8fH7kDu1Ikdch/WDg9uFMi+WYioHrAlyP5VM5HB0ofJ/3V
	 IXMAwXjrc4IWtkYA++rvhqVcqdFZQ38491Y2FM9+GGqZk/vlpi/N2EGAjwQnUFaxr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7x97Pwu;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40454606A68F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40454606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7x97Pwu
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso667847137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005882; x=1797610682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=J7x97PwuV53t2GzL36+NYjAIgyTaLZYLGYIyfugIlo3fh9iBtPhKEJr2o+3IceavGO
         BBQbyz6dIUvDxwoUy3loB3DcQU7uWz2j/Lqolp5Vr1EBgBiHZLMuGG3IG9YQ+EG/FDBb
         xLTuecle5dglLL9mCar7CAwYrtf0qWh1fRw/giIWK7DkvheGwAVIsGkVddT8/YABH+87
         wkfEHw/EphSMCdFulxy7CNgRQJgf80HajzLpJPo4PTGYm0NyBmwjzgPgTzP7htxxeb2A
         ULmjVyRseGE2Vs8XhJWjob8uYkGIc9njigGPQlCK7FiKwDKK134eToqh35tUExXk+HNC
         kn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005882; x=1797610682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=qvY5UR+jzKOGn415NLObpZ64vMrF2D7pbIVyJTxcpqjwKebeB5QDUCmlu4JE7pYho6
         jeG4fqytJJUYVjgM1TA5UutAy09QfdbS4CkONm1XcaGlt2X8/A7XSOjdE+8IlFfmhJZe
         vZzdYtT0z8l5uvVq87YBtTR7CGq1drMc2jf29vrIv4SHM88xbtCX/ezcC1mqB6ecI6zu
         mYJkT0IwWebo049QPC6TvzuCU6dxxhrmyKB2Zeorg8Qu+yEJqv1F60M4dW36i7CNIh82
         fSCn+c74gFXDQiIzCbPo/74mFx0KCFS3GPWqnRBqh5x9A/hjAXjEyRcuJY9xjYBSCSDI
         pasw==
X-Gm-Message-State: AB4q+uHPizygBeC6kOf0nYeff4Sa8/gtjMI3DV54LBavmy0z18Z53JUz
	2g0zwCAIIE28IJZjA4pjTfMAZJ3sPx0SvdzTMRvlLuRVj0l90E3RNhGAHWaRGJ8L
X-Gm-Gg: AZFdTZdAxhfcWyVZqR/Jw83plyIV37WmESj3dP28RG5TCEa0oBCjuUEgytD2ND1bqPz
	xbfBr+EwJ+VeYYfQS1qQ0kW6Io7mJ8CRZnWWGP/fwZGd5+xDXXKWNdj2c4c6m9S/vfS/ab28l41
	SbkBBIRV/fnp6ul4F8PRPaM41G8qt/nLIhUCQTavv2CutdbJ4O+NrY8Rmy5yw/gN5crEeLbkJLF
	o6dBVuerTd2118GikRZr8+usKiArqOW74/ZgM0FgTRq2BQo5RlkwY/rd8R1HS0UwDVFUI67YktQ
	M4KL5ixrjm1wvtguNFkb98FTiaDkNhmW9kxd9xa9a8ZQ4ReVlKZ+dXunzIQEa1CseIh+UJONBz4
	0d8BKaTrVf/VekBhBW0dPovcS393tgbBNoSau0aLm6UxM8Lx2hWNcN4fZ+PJs+EwjAOX9BCVnm4
	TGyeLQMvbBT/BF6XQ2jU+JMOkegWw1dbkdX7sS7Xa08yFi1r8aVdoqKHSvX9b+wDACs8G4VluEO
	VerQayxqxsKwE/YKYKhczyNoaYID5SH8grWMgibWyE6pyuNJzwoCwzOm8vNZh8Ler48WrbtLdOO
	8Si+Bk/dZdj8DtCJRBeYz0928mJQxSrUyt8ewHnDZTiCmLCyhHIfx8UUq6VjYsnkuUGHvRRjJHP
	osMRhm8WdnOhYKKPctmVS0zspOGJwZc8CxATZ1aHWbqhUNzlZI3/Jt/5guJZ92r/6cPtUDWvIHW
	O2
X-Received: by 2002:a05:6102:1614:b0:7db:38fb:9f38 with SMTP id ada2fe7eead31-7db7317035fmr2528704137.10.1797005882179;
        Fri, 11 Dec 2026 08:18:02 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.01
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:01 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 12/39] shared/bap: Fix QoS direction when synchronizing to a BIG
Date: Fri, 11 Dec 2026 11:17:16 -0500
Message-ID: <20261211161743.4125097-13-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

bt_bap_qos_to_iso_qos() is used to set the QoS of a broadcast sink
before synchronizing to a BIG, but it set it as transmit QoS, so the
BIS sockets of the sink, which only receives, reported a transmit MTU.

Set it as receive QoS, matching bt_bap_iso_qos_to_bap_qos().

Fixes: 6a03579d170e ("shared/bap: Add APIs to convert iso_qos to bap_qos")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/shared/bap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/src/shared/bap.c b/src/shared/bap.c
index 4e9be6b5c74f..649fac2dc16f 100644
--- a/src/shared/bap.c
+++ b/src/shared/bap.c
@@ -8663,6 +8663,7 @@ void bt_bap_qos_to_iso_qos(struct bt_bap_qos *bap_qos,
 	iso_qos->bcast.sync_cte_type = bap_qos->bcast.sync_cte_type;
 	iso_qos->bcast.mse = bap_qos->bcast.mse;
 	iso_qos->bcast.timeout = bap_qos->bcast.timeout;
-	memcpy(&iso_qos->bcast.out, &bap_qos->bcast.io_qos,
+	/* Used to synchronize to a BIG, which is only received from */
+	memcpy(&iso_qos->bcast.in, &bap_qos->bcast.io_qos,
 			sizeof(struct bt_iso_io_qos));
 }
-- 
2.56.1

