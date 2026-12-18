Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622113;
	b=UTmmhdx08M67BDPbxzaTrR9KFdWE9CTx9aKDviyi8uZwkvs5/F25jIdzPhewbRhi7FUl
	 apV6rVHqxurNXILOtvulKom6nUEjk6sGzBkZCfBtLczDN50J1zdTJX/km9tgOXfpYIY2q
	 +hbOZDMqin5VKGcO1g9OpLeDHT2dTVez01DK5E0NhtIUw936nkXtoRnCnI1yuFLvviL4T
	 LYMf50g3vwep3vJPhrgGTB6RYto9C2+xU6PdIU/CjJALN5ZgzGgn6oPeE8vUQaMFc8FAp
	 byFNN3qk1vPNR+JVJx90KFpTwEIxCfU0k4MMBfAzVCVneMT9hGqTezC5SIrQ+thhnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ymnXbGCNWSsaL0NJqnGFVzZRnPwCutZ8u0Zuw53pE2o=;
	b=X0+Hz5+05lv3rjEiR3OzTgIwrJRdsmdD9uAXfSdX7gXUWePTt9dmKTQ4EbOgEavn7HRK
	 7o/U72PYoZK0Ca/XvAdYI3ofoI/DJsMjYaaziOSIr2ukVJzRQRFxwUpaIk0gqZjzstxAM
	 Plz8WjZnlA/50qKwFoBC8k7Yp+fAuLYplr4onaW27YvskrPn8W7MW503eOmC9R1uQ70E3
	 NfQfbcbmNYkgtwnvrdqZ/ZtsIxD/TP7fZA+AdxNH4qPyVONR/uwmtn7sOP9tVyj9ZukT2
	 CPLvRbRQThSDUZ3N/KIl9M7hGUHNnif38P10bXJID7K63i87MMY+DweA2tpLJtUqdUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUaCQ0Qc;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3635C606A337
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3635C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUaCQ0Qc
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f4f5bf835dso17605955ad.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622112; x=1798226912; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ymnXbGCNWSsaL0NJqnGFVzZRnPwCutZ8u0Zuw53pE2o=;
        b=cUaCQ0QchG6S1WIcT5ICVznrHIGn8s5EGgFGQrHgt20v144ngU4qH0KKIJRVMgGg09
         DvjQNjDbnt9g/Sdtck+SVnDKpvHJ4uDZw0OfbcDztntBx9t7rThJk3pKJrmaizCOt/y+
         eScD2n3/OHL6cH8Ly46klmP5KRos7sTm/JA/ygdLdvsAjHRsaq2PItwxNW31vzO0NkPH
         8vmo35a4+fU6iX5DJlUVguVTaXc3GOYa9EYB7bVFGVRikUa1h3FRjYltfJak9wyXxOBF
         bUtLzfGqZTS9OrqPxH5a6775QOYkd+vzEFy0faZ4DuhDG2p9TPtxJskITeftZrL6Gy7u
         uSkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622112; x=1798226912;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ymnXbGCNWSsaL0NJqnGFVzZRnPwCutZ8u0Zuw53pE2o=;
        b=1ZcqFEuhVzEjWxiE+2Co4cjOq0bMVQind+6Z30eMIBd1IT41YOttRAaUKKgBi4XwPO
         vS44z+vsBP7tIHZPYmFq/agKZ1srYXwhh7TlbRB24HDG8zpnaY/HOxPXrGMX/GhIRd0p
         IJ4nbuUn3ke+eUJ4iMhxYQ/n4COuBu34u8/JzAtrtBHRJ3Q0FUzY6gfOUk7Px4Ok9J5F
         DG+i4vzBOA9w3cuZjk3bfwwJJ7O/eGmySpyW21dlWQ7rA85oNj9FFLVi6Dap7WgeGNmp
         yc5oJ/ClwX8tqHOwrsfFg8XYPuIA4DLGrclLXOkoNXpUE09kC3VKHcE//WenKlbgorz8
         7mhw==
X-Gm-Message-State: AB4q+uHCwVXeU/PyO3sAVa8eh+/L+PCAcRrxgd6YIWJnO4f3ioodz64u
	+Aiuwv5RD6FlAuxoFf6te2Di+Q3f+PhPqfbr2HlMQIDP+87T7GU2B2u/GtdLYQ==
X-Gm-Gg: AZFdTZcafkPpRE1+i4cSbRCJOw2Wh2mpy10QyEauBVlsWapFnMNkvoFRU3OA5XFS2do
	flb5gXuiI1ou2RvstcnR8gyOn8KJqw/u6HJpA1FGSNEX3TCvjHm+CejwxltmlQz//FcFE+cmym7
	+FfbJAY+igDNl1eXG0o6nwRNvk9EweMBf/IDTq7Kj+zxNj3wAWT2q25UrxnX10R68v5iLB0NpvY
	KYnhkyyCcvCM5VWkpRdOa8+xkUy+JBvWgLpQAByl4EO1o2iq8iKEWqo8v22qV620SoyT4oswE5P
	rtatds7iWrIdICLvSRJJt1t5Asmiz5ORkJ9eVvTuoAJ8YfgYIZs9B7F4fxwiY6j5QQJwLC4A7ue
	QfgUKQZPqxzaRauWtsmsL8A2suUqN3IgZLeUFjhdQHVV9nXujng2UlXADT97muDbXIrbjYCYrH1
	ZeODpT2wyn46EmInW7nsRZuG94OmQc2JPbTVh2jAv172rmcMsggKCnMeD5WXvI2Y++VxgVuSGgF
	cy6gDLu0JIlawYEU11J32NPl1jqp7wBpJmdmhzSqSq8OhHfDk+n0Z/les7xUqPwF+P0Q3RctUFd
	iT6e9+FN
X-Received: by 2002:a17:90b:4c4f:b0:3b9:461a:788a with SMTP id 98e67ed59e1d1-3b98f6b32cdmr2901095a91.41.1797622112472;
        Fri, 18 Dec 2026 11:28:32 -0800 (PST)
Received: from [172.17.0.2] ([20.64.246.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm762808a91.14.2026.12.18.11.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:28:31 -0800 (PST)
Message-ID: <6b25895f.8d7ea557.3c7ec3.ba3b@mx.google.com>
Date: Fri, 18 Dec 2026 11:28:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7358533581603332836=="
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
To: linux-bluetooth@vger.kernel.org, lk.gzpc0@passmail.com
Subject: RE: Skip client features on broken devices
In-Reply-To: <20261218-client-features-v1-v1-1-0d4348f4151c@passmail.com>
References: <20261218-client-features-v1-v1-1-0d4348f4151c@passmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7358533581603332836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247964/

---Test result---

Test Summary:
CheckPatch                    PASS      1.96 seconds
GitLint                       PASS      1.17 seconds
BuildEll                      FAIL      14.88 seconds
BluezMake                     PASS      244.72 seconds
MakeCheck                     PASS      14.03 seconds
MakeDistcheck                 PASS      124.98 seconds
CheckValgrind                 PASS      299.91 seconds
CheckSmatch                   PASS      249.84 seconds
bluezmakeextell               FAIL      5.65 seconds
TestFunctional                PASS      1629.55 seconds
IncrementalBuild              PASS      282.00 seconds
ScanBuild                     PASS      889.27 seconds

Details
##############################
Test: BuildEll - FAIL
Desc: Build and Install ELL
Output:

The command rsautl was deprecated in version 3.0. Use 'pkeyutl' instead.
The command rsautl was deprecated in version 3.0. Use 'pkeyutl' instead.
writing RSA key
writing RSA key
writing RSA key
writing RSA key
writing RSA key
make[1]: *** [Makefile:3338: unit/ec-cert-server.pem] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:1323: all] Error 2
##############################
Test: bluezmakeextell - FAIL
Desc: Build Bluez with External ELL
Output:

configure.ac:21: installing './compile'
configure.ac:36: installing './config.guess'
configure.ac:36: installing './config.sub'
configure.ac:5: installing './install-sh'
configure.ac:5: installing './missing'
Makefile.am: installing './depcomp'
parallel-tests: installing './test-driver'
configure: error: Package requirements (ell >= 0.39) were not met:

Package 'ell' not found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables ELL_CFLAGS
and ELL_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.


https://github.com/bluez/bluez/pull/3075

---
Regards,
Linux Bluetooth


--===============7358533581603332836==--
