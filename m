Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985656;
	b=vUo2bOUjsVW3OjKRLG8/FefhWi+6eoP+1Ke4hBGvT9gNWj+ujyvbrNb5zrcIqS55Zwqz
	 X7wN+T9wgzoXbZQT7coS+XgQjlO7RdXoU30qzYrOyMC1n/KN4cq2BfDJ+lKllfsQF5lb2
	 4hXYPIqYMLxjEGTbcZeRWeWfc6PZ3Ig/eFO2/I37Tguq3MG0c+cF6B+HVE2IuBMLH5D1V
	 QuEgOfTG0wA/2TyVDBPxJNbbaILVeR9lnzmOG6mZoiXS/5KGrModJA9i/Yh6vRg+Iizdu
	 6ZUOAQ/LXo8XXPOQLZHyzlqmM6BeYXwCU2Eae1o82dfc4Q6JC65m95WFKtxyaB34Ckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=38AvENboGok1/aSqoW+gIajx8v2Xb/jxwDaYFEH+d5Q=;
	b=UlUkEup/kadCMThgteFOsnII4f5f5tROiQYSPRMqICusqQiELPCPfhlQzGSvij03RxYx
	 xis7LFE+LoJp53KE1SQM/4qzPVU4NPf3dOB2WwqL1bxgkgk/JyyQLGcDTaR+/lUQ/+B2r
	 aQ6ylRdnI0ZHTt6PFA+jMUdDZgsWo64mpHRvy+Xm9RG+EZlnNMftBXrSQ4VeDF8zOh7qD
	 hzLT21kp3kzgnswYsKpcu4oj5xhM6biKeTSncY5SP498HKJTLPnFXbEl6cqyUz0qQIeCc
	 s42tuKOoAZMR9LmDWIcyXB0ato5rl9X81ipjQl5EbRxV/GxyDHs/0yaRiTOQ4x3MRMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cw8halA;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90013606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 10:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90013606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cw8halA
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b61b418e97so410453c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985656; x=1797590456; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=38AvENboGok1/aSqoW+gIajx8v2Xb/jxwDaYFEH+d5Q=;
        b=0cw8halAPdB0V/mgEaYmcWitPGOV/22Nu6GItTF+9X0MN3RbYgv6Wv2Rf2qEvrIPt1
         0+8bX0rEJ1Vt7eXiyn4f++TFsw1pJlZpomAGSbjG+ta4+Fwni5abCvSPH3PnSVqmgx/m
         VLzJf4UPT6mSoi6ulOJzr/MDeL9Dg7tOSElVKkDyazDTrRcd2VNK4d3aHaB4rDVk/1PI
         4tB583EkWi4khGNueOqfpa0lVnG6vDrCDQXgROytIjBoLafHO5eB1uW+pxTSL9ZxguF/
         koADKA+FmJH1J0RPdDwUjgfikX4WNeHPBvPbJkLJjyfxVJV0KBonB18EsckzjHo9AGFl
         a+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985656; x=1797590456;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=38AvENboGok1/aSqoW+gIajx8v2Xb/jxwDaYFEH+d5Q=;
        b=0QbmK2QS6e0XY5hCrTqqjy8f8Nf7Bc5r65Ufx0C9d2UTSk+YawqCtfKGJGYJ7X3Tnx
         NTD8pMLHX9d0VwJCRD9CtICnLCg9gLxQ5aRXxaU9B+/bvACcU162dW1hTILINyp6/NOy
         r8mMcCL1UTkvus+qjIpsiCicaOVRRaiuoVuNR6Iov7m7AN/vS6oW1wKWv0y1SpiXlPta
         cP5/sMcp0k2uo/mICumStM1M7TVUhJWN2Nv3MzUSG4oMxeeqK6wTFah/EbxSnhrctbo8
         cYlcjwaeYSbtlfi5RrqcjUVROEmQ8HL2VL/1Afmj/TlOH8i6C4bqbkFWZfy5/eFg7Lkk
         a4ug==
X-Gm-Message-State: AB4q+uHWRin/GMhA4JVrhA7f4a2l7ORaIQS8/fIORU25XHCDENtWgcEN
	45TFCE3FUukdwAp3E4dlyWMOFOADYIxyhoJB16abSBXO++UkQFiJrJtuRZ/OyBzu
X-Gm-Gg: AZFdTZcUfnT3IM4h4SfypB8z6dwZU5ZGLQt12kNmaKcFUzDVuVRfEk1S4VAGkVBwWMp
	YUuIhLx3awAT60RhGMwrAOYUGXNj8h/bIIV6rH4JR+3pOCpghCWudo24NXPgE/VZYvq1/Kz8TLD
	bMiFkHej96CEj/Z5JG59tCczJDf7yyrEXIwdfpfdhhnZRg61rP7Zo+ewrgyQgCMhDxI+1CDti38
	4vR1CMeQ62Pimt8KGL/Lw02ugDdYYsuusEKnplU374G6VeDWEOMz0EBxQh8MKNK4AeoOAVGr+xf
	qs7V+Yp7XHlGgJG+Ubv0AwhTatlgoCEOGhjsjxH7PhO32pUTh8y6D5zEk8VGVZViDq9Dl/wLEYg
	fh6heVSd/hsc8pXBI0Mr7lIWJtccmbP97EQBs1/pZz1Bc7ValcgqWX6glgul/Dj32wh1V9QPDrp
	33nPFkoJRhB6WqPxEFgo02S9ab9aGAWfl1nzA1nUFmpWOBdYmFkxir6UNUzfh2T4ijWohkXABCO
	m+INSuWsXalDGUew1FGNENHB2+oDuIwoiM/6sJvcg7wPDqLrFB7v6ugZMAqgKXB6tNkeHGrHxd9
	TvSijoEn
X-Received: by 2002:a05:7301:4198:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-389e367ff79mr2406246eec.37.1796985655593;
        Fri, 11 Dec 2026 02:40:55 -0800 (PST)
Received: from [172.17.0.2] ([52.161.45.226])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm4455675eec.27.2026.12.11.02.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:40:55 -0800 (PST)
Message-ID: <6b1bd337.fe5e9244.337085.3fed@mx.google.com>
Date: Fri, 11 Dec 2026 02:40:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1878861737347519043=="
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
To: linux-bluetooth@vger.kernel.org, shindeswapnil028@gmail.com
Subject: RE: [bluetooth-next,v4] Bluetooth: btusb: Fix RTL8723DE warm reboot
In-Reply-To: <20261211091324.10309-1-shindeswapnil028@gmail.com>
References: <20261211091324.10309-1-shindeswapnil028@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1878861737347519043==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/btusb_main.c:997
error: drivers/bluetooth/btusb_main.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============1878861737347519043==--
