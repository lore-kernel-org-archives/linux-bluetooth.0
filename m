Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369156;
	b=m+2A8KY45LnJoSi/B+hMtdSUCcMuuWokcSNE6/zbY7U97YzKBm12Uuh3AbEvk48L4Thd
	 pedSDIweEP86DgNV3D+fzo5IhEmjrcrMcHOO3EX/UcgJ/6bPLqq1dvmX/YRmV1vM8hvAw
	 8DRRcMH1MESdx3rqXa0EQpYfjUO3Qq79X/Ow51DK5f8pF1os5N1DvP2dyuqvkZe9ZYUJt
	 Myri+UZh1qrYs3jZktueNlm6XLLwTJ5KxU+cJDf1N2Oo910+yOk5fH3t97e93kx7rsBSE
	 xT6CqIGH9ZTWZyrCZyP7ks+bIaMkOK5nrQslBC4FjibSQncYEXAdDGQz4bNu15f+JTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=n5mygMfWDZxETfsupddgBq6Lz8TmlthYlFRS323z9c8=;
	b=x5aQ89sB8wGdmrGi2EMfPVaICR6J3eNPb6JO02GkIgBdFj37HQBud8iIYsfBEp5V681F
	 5V1OHfBOdmpbe5Rzq9xykBuEIhzt1ixJ+achj6jKfvjU9N38yQMMHLc6zrDIsrPC1YFsF
	 50ISyrfGOuHXYbsbbxTsqAyfW6klfws+zV52odz9qxnJStz4/pC7MeFXZlCM8hr0vBnYu
	 NNRhOS7j/DV5SrdfJTOb7CwCSn6l7mXj9nkqwYjtAG7jEaI7EUlb3E9iM7kPCAUd01vSE
	 GzVUJvwjubSuskXJbww+7jL2DtTI2pXoTSVx7cL5VBmhXZkyZgHMlA5je7IkxkL4N7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gki4EIAa;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637E6606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gki4EIAa
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d1820958so23394976d6.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 23:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369155; x=1796973955; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n5mygMfWDZxETfsupddgBq6Lz8TmlthYlFRS323z9c8=;
        b=gki4EIAaYELKA+MCPwaD+iLCb/A0RTktKQSF30Ga6NQBSd3Aqmc+14F7446D9thrIT
         nptnZEfQcC77Mrp6KyST/xNz4cEA47V6JKQI16nH8thBmwLPCkdv25rR/9f6AVjzLI4W
         soLpfmUdYm4Hv6r+dXMYIGAxG9FOfAIkVVvArDlWd8YRhzDFThvpgPG3mPBEbnthvTNX
         lf9MYuvn+feSFUlHQz7yk3PtsQRFwOFglEGcHe7XWXbdfloqJh/9T11Cm5PpHSDbRt9e
         Sb03jNTu/XorWRG5794krsDTZxTN814PE5d8Y79pKypef9XQxeqcAl12w8EZhIHiFbVy
         IBkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369155; x=1796973955;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n5mygMfWDZxETfsupddgBq6Lz8TmlthYlFRS323z9c8=;
        b=g1yV7kyqG8JNVlHInU6I63kvmvW99MaTvnbSvio7SK9PkxrKTsCqq6KkGJikvLFE+I
         aXasm8T6488Em2wN0pFIf2aIdKGJi1qNKvButS0aaIE0M/uuuLgh5AoXckEoshZDocyV
         ntbO4C+D1jWXUvtyqovfq/6vOkfY435xr/dvTRSk7vdyMZXaSdrPaIc4uKvC8ow+55+s
         ao7nMuQ6m9nNiUZx2PplrqZ6/woQt88aXrIvJBjjm/E1tCjs6P1Qqa/na61QMzrKzlz1
         SplxuCdteH9r5RRVn5LFDG6Ybb5uNaWV/DCjBchkMXOed7Bnz0MYg/MdvUpcq2F94jKv
         6I0g==
X-Gm-Message-State: APuU4Z8AAuTCEDiYtE0hXCJLppomQnMsEcLa+rsGTLvHaxBLu/ywb59Q
	2SqQXqkpfkWZDQK0w3n4yeyjzybQvTWf2LsXkFmUU/XPHo2R1l3uaDkNbbrCow==
X-Gm-Gg: AZFdTZeSyqAFp5dwlKlGmJyOMVYuaGqCT+Y555GOmDmvA8cQPwzP8sTS/4h8FVHD2/3
	ul0973TG7POe0yElp0EsOhbiYaUgd9vDO0ZgImRMc+6s6P3YGGkV/BU0uaxzM0fPe/l9fZsMNOk
	0gKNuiZl5TfxQKdCjpK74rqCjKNmXIjw6hV/hkiynlBkOooUhrZ4FOi1TC79LQph0z047526yxl
	BEv83CcH5V4Nmt8gcpFqINYflwqvOw9M1OEstYxQw4RK3+NNEQ2PzIhMZoY1cr4TMa4YyAaDEIC
	ZdOgpEMtOM5IdRTy+1MDTY5HrN7BNzjgRY/E2MEUos1Qsq8WP2q7010c11frdzLqC6BTECUQMfX
	Elhufh7fw61fn0VtrpacPVFclQsIWSGPdrl0vbemBpe0JwKKoS4EsEOk1ZHHy0cZ5/+zNKt6BKm
	kv2nwwlhPiPHlqdpbPkx04JcSyYBTa4UwW4UuEXspZjzq1xVymQq/t1S5OlVlttr/YesLjCbzxe
	nkvM+diC2yTzuDCDaYtXR5KCM7okH5be27d4gwVzuztsvvahaEU1x1JrRuKCw==
X-Received: by 2002:a05:6214:5094:b0:920:fed1:a8da with SMTP id 6a1803df08f44-921d4e8fa0dmr72893916d6.7.1796369155213;
        Thu, 03 Dec 2026 23:25:55 -0800 (PST)
Received: from [172.17.0.2] ([4.150.101.80])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm16806576d6.1.2026.12.03.23.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:25:54 -0800 (PST)
Message-ID: <6b126b02.b225ac8d.19a9a0.76bc@mx.google.com>
Date: Thu, 03 Dec 2026 23:25:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1956034270612757034=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, khidarlaminehamdi@gmail.com
Subject: RE: Don't probe LE Audio profiles on unpaired devices
In-Reply-To: <20261118141438.308232-2-khidarlaminehamdi@gmail.com>
References: <20261118141438.308232-2-khidarlaminehamdi@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1956034270612757034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Don't probe LE Audio profiles on unpaired devices
   Pull Request: https://github.com/bluez/bluez/pull/2845
   Created:      2026-11-18 19:10:08+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1956034270612757034==--
