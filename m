Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515211;
	b=Tiu5gedTngWGrwxsp1eGSKX6uxZbGl71NKS7i+QEhgGpaLqrW+6nGNh05610hr32A7dv
	 6jvSA6JcJX42Q8x5wBw//sth9Q4GFiqNRWgzfCtNuVXS59qsFgFWJQbuSC2ATo0Cd6QGK
	 e2OXu+TrZdcpuL9NNn4kMvDBCbZjkRbjRUkSNhJ2h5QYv6fTdWAlCI+fV58wYPeSJfZk4
	 zpAZyTscFfbyKN8nZ6cdbvdZZO6XL49UenaouMgmB/slNBrVnE/u+3O3eX/P8/pTUQ5Fi
	 HEE1KoTKrGf4DIZLdiIUMylAxgBcgGMIld4w727zajZRfPaKRS1Q3v+XrUaJyr2I5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=RfXJT0oOPCdlfnPJTCPPBhBm8VN0LuytptLvuCcF9c8=;
	b=gMPipvfe+Y58OschPelALtydLyex14J4GvAvexc6HFpLNiRP+hNCgy1k1XMFu08Mfa24
	 xqDnw2GnLWiyK2GeMHg+ss5sMuQ3u4PrsDSWJkp9TEKPzjoec29gNtyJAX9ZKegVlJu0o
	 BMuugncNLQLRlwYFtNtoS/w2oBfcZwAPrhDX6Tb02P1j0OSNvrxsyQIag/avw6MzkFTAv
	 24BohD1AZUvbVdER7l7uPuHZpZYL6WBXQBDqbchmfod1Z4QqqcAPhzeeS6TeZ+gA9D+cO
	 Y5H6Sn6Vr7MDwBi9r1HxUBh3aAVvl45iDAzeBsahJSMqsIMygV8eiK0/RuH3u85pYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5zDbKyf;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665FD606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5zDbKyf
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so712145c88.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515211; x=1798120011; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RfXJT0oOPCdlfnPJTCPPBhBm8VN0LuytptLvuCcF9c8=;
        b=c5zDbKyfQub/Kw24ZoKOGFzw5WN9xGiGEc5z8xCQk6IGtovKR+TRNqsldLtI7SAq/Z
         TOrnDR3pd0WUOMo0wb5/AmiN2nH483/nWTevTzu+esB3UpwVfmjPTsevf4VIhYAEdnqp
         +D2uS7a2bldhnmUCoEm+Xm/YoSOAissW0MfkS1xYQ4OFBR6GUfNfkELCvVI8v1ohRj6i
         1oz9AzTRfTfkdrmRHk/RQsF5dcrF9X7DJciA4p9FtSWDyvlWKEYOCk1JG9rTi4VB9IQV
         Ko63JJjh5xk7Q/XaZRH1UN5sqRsgqHUwhMi+EkuBMCQd/YaiWgusrD9RG5Fc9mn0xyn6
         ZBZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515211; x=1798120011;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RfXJT0oOPCdlfnPJTCPPBhBm8VN0LuytptLvuCcF9c8=;
        b=VJuVRcXzDWaWjw7gXeamHGFPF+hkemmmF6JG3yOSdEMmFyyAVHayOEnmRf3ahO3pcC
         CrFrL3lfw6GTqiY1s5zADCbhtTclNGF8iOdfH7SM802Dg1QzSO8PatbIok/2xFMJorgY
         cvMPu+5dXRveYzCWKPIpr0fquAnvcDiv2RU2+VpWXeqt3cGDSWqb/nYARg1cZIb3h4sx
         Wlp8AsCe5c6C7u39OczNcJLYEoqthnzteXq9gNDy65D1SJyUgE/9OeMsRJ5tptBDr8lh
         8o8PkmhQYNxhLq9BDKXVf7YYApKOOGgmei2uDyfS7hoH67dmzdKUgtzBfCjiNWhRT8mr
         9tEQ==
X-Gm-Message-State: AB4q+uGbckQzNd0YhvJIFPq81V0cR2ZZAJQtuhR5riK17O6NPzbNdIxo
	eosj5NaBg/bNHNaLqKy1v0yUTFsbWvWWKFRYERvUe8IOBtPlLs02KuBjyBYA1g==
X-Gm-Gg: AZFdTZc2ocIAo0r6hnl9N4idKuc1X9wEWs/kVQBD5eWDIEZxnpTCOECF2sJPiY1Gusy
	k34KXlqkB+/ZZIKB3Q3dU1W+mDxf/AHTtD9ZjNHwlnupL9SBma+Q8m897iRDTZOtzxvcY0JAYr5
	ygtDDf3FV8C1SxGYms3O4KwSKGVQL8ozvdQvaMDlqF2BnpeZGBSoAbIosaJGijFC3HWx7djau8k
	jLROZ7IphuQHmEUnhbjhJjEPohozPXD7wOoLpyrpMTuKnaN5vEr4FAIuv06m2b5V97HJP1k2Y2Q
	7hwjrrWzLSXI+IQU+L1401/j2NFeEvgQUBwca/uyTerd7GhggsHsJS5DHD6e48PdOBUKUhUwihH
	fd+lLAHOSumvxpJupVMz4OTl4NByA0o/2TOOc5Rr0Q1GLyHgc0Ouvquf10bcv6jTZANMKOTlwyg
	zH+roe59zqmc/GPE5KCal3EU+YFkThiIe6IEQ0gbdTwyQtxZ21AAygJRkvID9//0RQ6oTtyIvvP
	PX7gDeTlxSbrE9/0SRJdb7lA7evm7WP3fgk2MRTA2Iiw0YYnbxplLyqJf+s1uAxKqZTp/KNQxGh
	MS8OZ6W/wFwKB2ccAzujYtzA1KTv
X-Received: by 2002:a05:701a:cc03:20b0:1b7:75a2:eaf with SMTP id a92af1059eb24-1bc07b7020dmr1832640c88.10.1797515210416;
        Thu, 17 Dec 2026 05:46:50 -0800 (PST)
Received: from [172.17.0.2] ([134.33.71.44])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm18392099c88.4.2026.12.17.05.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:49 -0800 (PST)
Message-ID: <6b23e7c9.0c53332f.14d219.3e6a@mx.google.com>
Date: Thu, 17 Dec 2026 05:46:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1526065329676918969=="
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
Subject: RE: [BlueZ,1/4] gatt-database: Fix use-after-free after AcquireNotify
In-Reply-To: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
References: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1526065329676918969==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246575/

---Test result---

Test Summary:
CheckPatch                    PASS      1.33 seconds
GitLint                       PASS      0.88 seconds
BuildEll                      PASS      15.86 seconds
BluezMake                     PASS      232.74 seconds
CheckSmatch                   PASS      238.17 seconds
bluezmakeextell               PASS      75.88 seconds
TestFunctional                PASS      1355.92 seconds
IncrementalBuild              PASS      245.24 seconds
ScanBuild                     PASS      855.88 seconds



https://github.com/bluez/bluez/pull/3063

---
Regards,
Linux Bluetooth


--===============1526065329676918969==--
