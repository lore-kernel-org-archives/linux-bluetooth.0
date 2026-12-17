Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544935;
	b=mmLG6kp7G8ndnPEh65L4V7GOS3VCXlUSYZnm2Qz9Ph8PNBCoqvbZSXbYSN+FJWWX99FW
	 sVXJB0YiKSpqAyUxG4wbqGRWTmnzzM3vNKqUDVxLVkumTnU7QxzrQUl1i1za3XrgyD/3j
	 /eNfFnW47CjK48lSrqbklmZrKd6qmbxPm6jBy3uxqav6hApuE0z4np5cMULtPCyaYD4pa
	 4aYl449LCY9OD27qrvSCMV9So1PgK5tQKos75CN+L/hvEbjOgnuDMmGs2t4YGG07cvMe4
	 oS3RuWFZFOfMIzMKdoLWhVLYX24UJb7D9ZKQNwGPCf7aBXNojuE/6B4qr6RWdyoL1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=wqkeZHQr+xdu4EYRIuVKG1PJ7ubucPGv6xWR+rPzIG4=;
	b=rZt6O6AZj6kMROTbOIHhBHgKprUUBGe2opu734rJYILWwZ9cLzjykHC8hpOkz75V056m
	 iYPKbfr3o1j6ciiVPPgmr+Z98iTzQfXxTP4r2lh2GtQR5Bl8jYGNiIv/eQfk1nGBEot/F
	 Cv0+TShVa0N7uRxjFPSab5GmIDaBfrFRqUQ50AruX1qL4361M02PyMBoAVRhx1Q5pqn09
	 lGhIfGGckP86I0PLFdiCWWBLVbXyDW0QajLgvW3zjU6TGIKrksOMpRS3i8g4B/vXceUnM
	 JMpOdf0RhCGeJGuPtTEJ4J6UZ2/tYbrxgLtagV7IWp5tR5FyZWrshWomcDTh4y/dszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcMP1mNe;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADF2606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 22:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcMP1mNe
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-50efcbd93deso69823fac.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797544934; x=1798149734; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wqkeZHQr+xdu4EYRIuVKG1PJ7ubucPGv6xWR+rPzIG4=;
        b=IcMP1mNe/T04dr0vWzg6anpVdvD3PI1BDznEN7frqCsNvcAcouygoJ1WOtM83y4ONQ
         DAFYf0nqBW8zhdYlEoMOQXSBVwGyCPGNAsyISlN4o87GVvG6ifYX6KQ1LqQ7Ykr/C7hE
         dh8sWNEFfLysPfbyiNw63GUENNmJjzPGu9QrwfDb/dknTLf5owTJcrHSNxUj8zQBEX9Q
         m144zPle9NuoTihPw/pSIybqgbjOlbeNO2qsqyVm3I9slB71qS/uw4D+E7M7uzeP7zvq
         IygYRj2yjg6C7apL86fuzlbMBCfXMZ+uHF1g2afdc/FxQ4BzY5bZMYLTSGNFrgm9n8oJ
         wvNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797544934; x=1798149734;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wqkeZHQr+xdu4EYRIuVKG1PJ7ubucPGv6xWR+rPzIG4=;
        b=0iVzXKjh7iK+7MgiqzfSmMlHhVrZMFqUu+ZXyhfmLw3CUnsyl//cVqg7cA+TjeClcG
         G5sTcOcNjMH8xeqeiXtbJ4kxMsAI9HJ5OU+t3IChDD3gexqdDP3VQbVn8tCBsSMK3O94
         DkE5ebZjMXcZMYtsGV/b/FTd9RiE3DeQHygKBtRjGVJyJ/R4V653QxvKDjD6Ui+CPJZD
         8izHRLLJ6QHOmMfkXS5LN6yZiSJ0Tqaq0y+5wpEA9eBDC3Tqf45nBDuILSiM0h9YwBIV
         54n8J3aEsA5utpDW2d23lJMGPgvpuu1Ba7/CEZGqeWNDUJ2gXKZUoUFBSd8Oeplq2mi8
         57lg==
X-Gm-Message-State: AB4q+uGrQ4izPEayvwVsqxLvdLvpemPzoJBk5GDbzc/vcKrT4R624HV8
	Egxv1/0KYHtySfj12BdUFK7cgaeVNqJ+z+4gx3bmlW7RrIzwWWRiNB/PK0QeGg==
X-Gm-Gg: AZFdTZenQx2j59ynIxXwCSqh6SGj+2AePuxOVaMAKBbZvz+YtUssNSKKOpDhHIqjT6V
	7+xWItgMXIH5jZtWcNbf/mrAp6Lp6RW24aWtPk/O2TQtcjXY5myX5/q3J6G9PHugVRCh2P03nd+
	AbZ5PkA9tZeygJ3f3bJnsRaEBzKjBlCX7jgWzuyZXhLs4EQRGqXjOzV5My3l2lsIkdhYS8KQPBK
	WoN1Zk0DSvcXUNkE4ioGowPZ1mfR2XQ4Fs6q7xmXfzfRem5gzIyCr1CrSX/8K4kLSRZLrU5wu7i
	+Bfw+oSLE8KB0qBk5UZLB+RSMuDfQO0ZkSccq29QLc8uZQ5PwHWT4H8/PTF+PuHBqGQ5IjAqSLt
	rIURgXQqh4LbISlAJEmpgrUlriOS4yVD/Vxj7a3rsgVYcYguZpCc775y3vhtx4/tVwKdsa08bRP
	IT7gICq2+/MrP8AdyYd4P7avN4cZka9dqUXZ+AsXdOlzuBD06bc6RsotrdOLPAexMzkLkucmIdT
	7+UeXsNNwfEiT/nLuOcPDityRiuexGQfTSxCVv5133XdqVQ9CSPa6cjrUqZzF5hCjVnm472XYkD
	VO2/QHeDDsM=
X-Received: by 2002:a05:6870:e392:b0:48f:e147:afb7 with SMTP id 586e51a60fabf-50c8f98ecf3mr2588475fac.59.1797544933948;
        Thu, 17 Dec 2026 14:02:13 -0800 (PST)
Received: from [172.17.0.2] ([172.134.221.144])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc01367bsm8632029fac.12.2026.12.17.14.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:02:13 -0800 (PST)
Message-ID: <6b245be5.7724c133.101db2.a72a@mx.google.com>
Date: Thu, 17 Dec 2026 14:02:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6937509709152333093=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: test: functional: Cover stereo LC3, broadcast receiver sets, AVRCP and discovery
In-Reply-To: <20261217182033.965384-2-luiz.dentz@gmail.com>
References: <20261217182033.965384-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6937509709152333093==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: doc/functional-bap.rst:238
error: doc/functional-bap.rst: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============6937509709152333093==--
