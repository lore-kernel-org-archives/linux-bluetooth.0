Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622078;
	b=W0A6rWH/Zt8kfDYEyEObKCKtq+IQZR72bHHTAh07/2cMFu+ULV6sgDN/NEQbpwHy67vv
	 kiiceE6/K58PY7h4Jk7JSStFqtIgCdXn6b5yiqOg1jvw4jTzU+3q5jEtI8klPUiJQ/bSa
	 xrmv8TsXrsooD0jVwe7o42gGxhD5DeQfeAWC8oiaSjNuUaxTAke+55sIJ7c+yX53Sw+jn
	 cT5NetLyEHuSJmTX+/anT13L7XxFyRsm2yYuovp0KEZLvjIIcV7Kzw+qRmWEO/niqKZBF
	 u9x4eW8oshXlZ3sIZmX1UryvU3nVFGgTjUF1OWtW8cVKJ0+rdtgGXW5nA84IlQW8z4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FX5bHBMMngxoO9hsDCMqDrpa6AXDEigIpOPDRQh7i6k=;
	b=yEGqZLd4D8UBKlm3BqUlJR0r1XJK4a2ZlGKCDszfAxxGIp8n89aMtuhmqgMMbFjBxwxI
	 IcV32DRWwpDqUUcdA+9LG8UrWdD/5rz/DpPmoHKB3+qyR3Y/2OG0wYFCdBqGS35WE7pyL
	 fCMEsiwIz/QQDMS+FHzPRO9D20cRNDaR0tOYFfal9OreGbmHaAzK9Kfw8TQPQPFQeV++L
	 JvTTMe/XuuoOOJDhnEu+KDkLl3AMnn/XMOQVGrR8wTCEoZkGQsXkL7TJ5umn3siu3Hsus
	 jLSoSoyVcz3GLcGt9PCZvjScmwGUt/0V1lx4AIPRRY3ejoUWHfVjOfeLYDQSLoReyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rv0V+txg;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0381606A337
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0381606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rv0V+txg
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so3014342c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622077; x=1798226877; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FX5bHBMMngxoO9hsDCMqDrpa6AXDEigIpOPDRQh7i6k=;
        b=Rv0V+txgydPtNhY78oKCrgDJlU+SPKTN1egUNplQ2XXvPHFjyLhsm8fuCzq60JAot6
         Na1Z+5zt2+Pt2oqNEMY+FkqawBWfsSVLeudgoLBgskNjPdkBciqZ7dh3Ml+NqShfgz0E
         eILSF4sGtvs1RyLbDRSxS0J933oE/IbhZ7bbmXyUXXFhSni8Qi3YJxnqkLCChFKs192/
         vTOU51ZW3qawI3T2SbxJ5m9ORWlr8VISU97npZLT1C2GcjP8HQ/LV7Lg7M5cXibrcgyB
         O2ApYYuqMS2r+DnuitPeVgolhB5rPkIOk7mncK3dFkXivV+77c0SFiHcS3Oef1Aby2My
         f1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622077; x=1798226877;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FX5bHBMMngxoO9hsDCMqDrpa6AXDEigIpOPDRQh7i6k=;
        b=j8TF8uCkJiM4zZj7oHDIuw4DMQ6CHROIo0aPUq9DTdkZS0ifUayXa2UAHP1lNhjaLC
         290hr1gIWWff57wF1821H0hE5kOARoeeSWlMvsOJ8vi4LrB2kgisel16MIF3X8sYAJN9
         mtv/7CnCDxRb2HFlUvPRw1OhU5tOsJxVTAj6YLDujD9DaidRSUoEuIdWtOS7l8p9qbJ8
         dljVAmM72l4Qn0/IWH7Z15NTaiQoolzpeWtZ5cloO3JJGuCCqzyv69M+AIsNVT9hcUFa
         Pt5S/Ta7FLVWe8mIEt0jWLxOjI1Kv6GJeRgwKNVH9+Bn2yQCfRfqp42KAbmxQsZ8bj/E
         x0cg==
X-Gm-Message-State: AB4q+uHh8aubbl1kKNPJt7ax7+cWI6xtfyi8MQSNDy27QRw9874UmOo5
	J+prdOhT5eqTvn30vgWq6n8lBGUXj0ocdWflNrWvU3W31EYpmzAnOiOX9lL8bQ==
X-Gm-Gg: AZFdTZfzVktmoDvXzakbdaD6B3dK6AkuN6KTxaZXMSyS2esX5y6SQ5OHmFtNykyRmdp
	ucOstK4xpCk4gCC/3RdHEQ888rfZpH66P2EjQuQahxy7+SYwINf/WLw9bn6/3O9FwRryrYpMEkI
	7JtOEfrL/4yYhMBN8eBPxf/CTSNMfr9IK95Zv0NhVINBt5zNg0o87vPqgCspVHZ0dmaFtjxTn48
	uYkOJPoWCbUNLB71KqtdBR329cexqrCBzpSd9oWfWGOQM4qfQL0XVSpcAxnRj0dHAy3/F6SnjHM
	aL73k9OQVf7gdA2FmlkOwbK0A/uqRR4q4GD1dZ91YhtVgkBfziZBdnIPQQLOzVsam+p+W3gM3pZ
	S2dlH+cVCmL6pnAyavGlkBheKqB3lP0XeRtg3EbId7UBGVjG7HNsaQ2hk++HDCWf3ef6PDA7uHV
	wGXyHxa1DB2n167kRnSLAxUvhRUdCWtV51cSQrQkkGI+9MwLyw8no/nmIiGz3z9DUyOj1wT5RLt
	MQwFBSQMuJ8X32hDeRcrB10PaK7RxA0cR6KNmQO31wAwPJxpUyVpUIGB2uCgmfUgXtum7vw/rET
	/MJ9szM=
X-Received: by 2002:a05:701a:cc44:20b0:185:b157:f271 with SMTP id a92af1059eb24-1bc0b0ac461mr5828290c88.23.1797622076922;
        Fri, 18 Dec 2026 11:27:56 -0800 (PST)
Received: from [172.17.0.2] ([134.33.77.36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm6892487c88.10.2026.12.18.11.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:27:56 -0800 (PST)
Message-ID: <6b25893c.4f5aa1e8.34855a.66c3@mx.google.com>
Date: Fri, 18 Dec 2026 11:27:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4656808747706976176=="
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
Subject: RE: [BlueZ,v2,1/3] shared/att: Add bt_att_chan_ref/unref
In-Reply-To: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
References: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4656808747706976176==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247913/

---Test result---

Test Summary:
CheckPatch                    PASS      1.14 seconds
GitLint                       PASS      0.74 seconds
BuildEll                      PASS      16.05 seconds
BluezMake                     PASS      238.76 seconds
MakeCheck                     PASS      14.31 seconds
MakeDistcheck                 PASS      127.85 seconds
CheckValgrind                 PASS      309.54 seconds
CheckSmatch                   PASS      239.67 seconds
bluezmakeextell               PASS      77.62 seconds
TestFunctional                PASS      1604.72 seconds
IncrementalBuild              PASS      281.42 seconds
ScanBuild                     PASS      887.08 seconds



https://github.com/bluez/bluez/pull/3073

---
Regards,
Linux Bluetooth


--===============4656808747706976176==--
