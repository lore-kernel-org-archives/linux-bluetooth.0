Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766904;
	b=2agXNr0nYgI9sWDydmOA99Rh3F72G5YD9iPqQBpW/UqcgYitf88ZLdyIvB/7/DYBCv5P
	 FQ7/LOjxEFd+jd+Nokxrj5mvuJZKyYpahLevAl8eev/l4Y79DMqiYdRdnS/4P5/bGl0fr
	 WX0VCLGSQYSbrPg5Fvk87pAeJs7t8hDQs3MnaV6UWTA6ACh0yPrXcTaZLmicnCrXinhgO
	 j33Sxe4ViEQeLoJlVakReKmasEwyaoncZwv34iuqZ0vq6jIHzZoVtpHnHRtwnODMf+gng
	 wbKWhYUaRHIncVoP9do7qzGeNQCx0VbqMJZh9HMc2Vg08eGPrtxD9n5wIzhSsZC+X2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=xav00hF8v2v8T8v1nE7XXCj19Z8UZ32Kl1FP3C5Bomg=;
	b=2Tn3PCvaHgu/LKB39B0xBOPvpvoDZKSErZysdcg/8EJbgUrDFcyaGQNtoj24W3kTEg1l
	 fzESyXNRkydXjUiLAAj5u1yw+UCQzOuGOzFXt4LuLd2tEs6DZymTMjl2NT/xYDamE0Raw
	 UqM3Koy+zjO8GDFeP3hhMna5Pd06+MpLWsu1iZy02PURZUIk5CMrTu91kiotzfqX9wOyA
	 w6zWOUl99CaNB994y0lkA8uPPzQGuhrk+qc40tZjWGuALxkP6o03OpsIroFRzlDDOPUuV
	 4wbsV5c6+I22riyJJX9FXLEnAsq5y8WgoUM27nfHJcjLrDv7acVOTC0URZ9IQE2b+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JkYChkXa;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD30D606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD30D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JkYChkXa
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so309256c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796766903; x=1797371703; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xav00hF8v2v8T8v1nE7XXCj19Z8UZ32Kl1FP3C5Bomg=;
        b=JkYChkXa238c6Dgj5NIY4jexsYuHDqIZmiy7rVwBFs1g4SyJxy8f07JiORBHIHg9yi
         rpT7rMw5+n/G+V9RwWH63totIpmnkuy54Z5T5GL2pPHe5FQdulMZLF5DObkbmxvp95Kl
         3LsCxCNyybX3CE0Z2ust6ScOUsJud8qDDnBIRm5VPsXJkd1pQbVAgQPqgtfD/Affj/YD
         gNqq+4jGbxIBpnpvPCt/FRgw66+1gOJKPmsMFpVYvds8bi4G6/jMp0RCDJfuO7TS+Z8Z
         93R5FXEMab5vAFmunyU4GUijiwXBZEskFXScVxG4af8lMH2NgSkxt6uUTkcGZjLukLeX
         Cj4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766903; x=1797371703;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xav00hF8v2v8T8v1nE7XXCj19Z8UZ32Kl1FP3C5Bomg=;
        b=jcdn2CJ8Ddah4WLNH3vmJ/ISE4jpdF1VfJMgm/485JIo5lTLosQX45S43dVWGivYbo
         3LiIlpG5/ZsumwTWzg72yqiPJdJ99KxwTvcKG7G6nk6YhyUdne+iNuzpD02Im/QCHCwj
         C7ha4o01RWd0bZj5uv+vXFyCpcI7ZLsDaeLFC3G8iXh/mfjJWWVaE8p1v8qOvTfGFQAw
         A/0J2vu+V0x9886m7ma+V9/z0TswiVB5epAS91UtOZbnAywd9N2y1/8rBzeUnL85EuZn
         1qtMC2OONTopunTRaT4JJzxc38abluC8vD2KC5Smtcff6hBCr2q8uaZVnSumFCD/9lXl
         tmjQ==
X-Gm-Message-State: APuU4Z+AeUFFgoq+1rOb9rpCENIVvNOJIjZc2jnZ8buHWjmH0XiuMCpB
	YsZwLnE+LcQtSFm2PGi25/03epUSBmkX77Xp2ShiauzeF9yAyG/Aqz5GYsY/9A==
X-Gm-Gg: AZFdTZctneC/iO9UFSeGqlkeWhIAxbIIfsCb+sqvmjd/iZY8EjwsBOBjQodXUW5IZSY
	sv+4krSsulLRLSeJK1hiSURlhyn0SjZ7Wgk0WL6ZOLxNbi/fuS8my/AOi7vQg4+dKz6kp55BryZ
	3vD6PFFr16xhfLLCHDmIUdmROGALjP+Od9sbL2bKWnhpdox9HNi/I4ylU1fj8qOSeMVZO4oVQl7
	MWs3GzMZ4jy2ef7Uip/cQbPGL+8SeT703xK+IyliMGkdK5g+9zq+P9EAfS62OwDg4BrrK8PJy2s
	qEK29n4Y/3kyAltmhTkb6aOWj8u15ijdGbNTGYMMiNDfjChXKrIvbq4TIHtLFH0BCluD+XCILk9
	uI4TAdNwl4qntlkSgMk2db/mVZBeztN38ApZq/fPT+L9CKyJA4Yr38Qw5QJLQQgct03zwN5KXro
	CoXUjPCrQUI/nh1/sIz6+/pWvi+IgsQW3m/KseYyjxm5xF+B4PqfU7mNAJSjW4CjSjgt2LP8wM2
	HTawqVENTgo6Nj02VLu/2CB3Th4MvMfk9PHi3QyogE/8guIcPqSQGphlQ418xg=
X-Received: by 2002:a05:701a:8148:20b0:1b5:4dff:8b67 with SMTP id a92af1059eb24-1b5fe88155cmr401264c88.29.1796766902747;
        Tue, 08 Dec 2026 13:55:02 -0800 (PST)
Received: from [172.17.0.2] ([52.234.40.192])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm1324449c88.15.2026.12.08.13.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:55:02 -0800 (PST)
Message-ID: <6b187cb6.8af4976c.341d6d.36be@mx.google.com>
Date: Tue, 08 Dec 2026 13:55:02 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6772257309874628841=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v4,1/4] doc/org.bluez.MediaTransport: Add Mute property
In-Reply-To: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
References: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6772257309874628841==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236015/

---Test result---

Test Summary:
CheckPatch                    PASS      1.68 seconds
GitLint                       PASS      0.86 seconds
BuildEll                      PASS      20.78 seconds
BluezMake                     PASS      314.90 seconds
MakeCheck                     PASS      15.01 seconds
MakeDistcheck                 PASS      149.09 seconds
CheckValgrind                 PASS      362.12 seconds
CheckSmatch                   PASS      325.26 seconds
bluezmakeextell               PASS      106.49 seconds
TestFunctional                PASS      1278.11 seconds
IncrementalBuild              PASS      352.27 seconds
ScanBuild                     PASS      1234.89 seconds



https://github.com/bluez/bluez/pull/3003

---
Regards,
Linux Bluetooth


--===============6772257309874628841==--
