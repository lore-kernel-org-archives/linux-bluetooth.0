Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903432;
	b=yxzjX25eB6TqPDciev2hG+Ur8jTGEWi/MFxwb44YrxaItonc9XqNlN/BYqGmC+rKPetA
	 nWNOcJj6Sfs6MsW9mCgpCUqLUh8J05KMkqYID/gKKy3blHKjT2xnGfDSsk3WajRtoZ7TG
	 nsBfukxcD10YscCIg2g79havuZNUtUOOuWbY/uheU8Aorjo1NkqZxOPwZw6i39ORAB3NQ
	 c6HmTsx2HcwCcTW6U0cpNn7FFib14mYl3Vjw67kQTj4v+LaIccdcTc+hP4pD21HK4+HSL
	 8v5DdaGzdW9hQ5od0EbEXadk3DWWcxJrAU3OW+8h2afpv3ztARZz2v/J+8QboaLwbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=yZOtAAqC4anTLqxj9u39Z4L6GWeXaAgiyR1Z/RM3jyY=;
	b=ebCtQ1HjufBmniB+1QggXs+N6MWcCYt1V5W9s4JMFO4O3qUUa/DDzq27aiIQPPDMSxGO
	 TwN4Oik9w5Lq781+QZ4kSEOKfcE2tO0bu9f/+MVV3sPu+LANT68wFPM4QxnD/5iV/+H2L
	 lA+ggPOQdlkO8UexsikwV176G0SR7qfb2TYEMgWevupm8IDBixNGuc19Sg2xmPF9z12KW
	 uYqNjjg+ejCbHaq7KB22rGvhGPRGIyB1CKbOteOpe6jZkEoIVHhUAeUv/YFp2LL9bo7j0
	 9QQWfBb9IdiymGC+f1Nl+GGPBPXC62KDlMy5sUYZ5CBWzSPN3uzAhH+AsLDeCMYmkKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fotw6MAN;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74363606A31C
	for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 22:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74363606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fotw6MAN
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4932b13c4ccso5194821fac.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 14:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795903431; x=1796508231; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yZOtAAqC4anTLqxj9u39Z4L6GWeXaAgiyR1Z/RM3jyY=;
        b=Fotw6MANTmQ5mYZvTRvwtTUzz/u9N9HZq3YS6ZRIiG3KLpkocXXrhsWby/Grpm86Ju
         Rx8qri2VFYnXD+gpOU5+ma2ep6XL5zdmQaqvjUvaIvD7XgpZ3ML8+woQ7oX6aDVYt24J
         NF09xjxs5YqVBAvZh2IvNrVT1pcEa/Qe86v4WRWCiiQbIkRHAFfOx0P3y7vBUev0Rcg6
         /zhVMGpzREoGrHfpEBnFf7XXhOxDIOZpVTs+KReFpxVpC42EqC12Z8h/Sc85Xndlc1ws
         JIj0zAnR+mkO1KpuELLszC2laDVLpu34qTBpPKgVqddBu/v3q1fPXLMy75N1VMw5HPsg
         gnHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795903431; x=1796508231;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yZOtAAqC4anTLqxj9u39Z4L6GWeXaAgiyR1Z/RM3jyY=;
        b=gNcrSCqYFJKvohnH8OtMBI7sGXdx+b3qvLZP2DY+BB3a01CCS2eK/4ZO03JFQrsRah
         eL1vxLEETF7JfqHfumf2Q28gq5hIrbRasmi9OElyxQU0BLt1gM8QmJWgsiji6kNmY7uI
         4C2DmlfJPJ5b/rZBHNKqzGgojhtWrtXOZVRN5zV6WPIZWjsnLbjQ6JfV0+2Y1Yi1rgQU
         E7XE8ygL5+Rn57zWt9jUtdWF6kYGJYkSQXBhOa4Tvrul2Yo3tqGmSRwI9Z1HkiVGN7q7
         zvIOWebXqSh59OWFtO85Wfx1If1PoKcACw1tBiLwwZMUzGHapHotEngB9mjQedhFr8yk
         9bDA==
X-Gm-Message-State: APuU4Z/KHD+OaBpTwb5MbHk3l+4LMNPa66+M3LkXqzDK/FbAt72kL04w
	Y5XmEr8rUam9B+zq5wmygBhZLjSCZMU57qpYYsSYn0R137Y8OvelD3PFgtcGqQ==
X-Gm-Gg: AZFdTZfupScP9DVXZ0ssTNP8X/xz1OrKBhMwksdxG3XQVUGSL+U9Qvl0fRG6EnVpdRF
	Yu1xdGTLi8qoiP6NKtUwAS3j/TNg5KkVV5Scp+bPC1mQ03YghYivYoVaw0NRcW1RJ5S4sxGMlxs
	cqvzMKv+r0cI1xUIuGsMY7+OdynXhu3YoCQpsvNYmcBMU3O0HuClY7n0X1fyBUyXFvDoLJI9Qe6
	H/8I9ATxVKBumsY1YrzXnAu9MbJMwB6WG+6s2f0txmfSJuox08zg+TqdMh426caLYLrjwz9OpBH
	G9r1Um0hKiJZ50fQRUC7Lo0uaIo8eWRsHdslFTucSu02T1nwWcKuWLbwKohLcyMsXXywjziOeMv
	E878IX7AwcMjJyCWW5yE+8X80v4ATupn4np8GDOJAxND8zQb5CTa9wBkQytgQX3ro+JlQWEP8b8
	4pYBluWaeCBzuUaOTbN8uBiL2hu562dmDiSTDBPO8wb/nW02Ktzg+rvnN07hVIGXt0nWGPMM1Bl
	EnNYUc0hdI6UU2fSU+1Ux3K2+om+MR19gwYrA4NaKouMerAr7tQs8ACsanKFik=
X-Received: by 2002:a05:6870:aa03:b0:4ad:9042:bbbd with SMTP id 586e51a60fabf-4bc8259b10dmr26100996fac.21.1795903431321;
        Sat, 28 Nov 2026 14:03:51 -0800 (PST)
Received: from [172.17.0.2] ([20.15.230.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm26075772fac.11.2026.11.28.14.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:03:50 -0800 (PST)
Message-ID: <6b0b4fc6.d0a16cdd.35d7fa.333f@mx.google.com>
Date: Sat, 28 Nov 2026 14:03:50 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3417750450210862704=="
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
To: linux-bluetooth@vger.kernel.org, frut3k7@gmail.com
Subject: RE: device: Add per-device bearer restrictions
In-Reply-To: <20261128144557.191151-2-frut3k7@gmail.com>
References: <20261128144557.191151-2-frut3k7@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3417750450210862704==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1225211/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.68 seconds
GitLint                       PASS      0.24 seconds
BuildEll                      PASS      13.23 seconds
BluezMake                     PASS      170.45 seconds
MakeCheck                     PASS      12.86 seconds
MakeDistcheck                 PASS      95.23 seconds
CheckValgrind                 PASS      222.08 seconds
CheckSmatch                   PASS      175.98 seconds
bluezmakeextell               PASS      60.32 seconds
TestFunctional                FAIL      904.16 seconds
IncrementalBuild              PASS      175.66 seconds
ScanBuild                     PASS      601.59 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/1] device: Add per-device bearer restrictions
WARNING:LONG_LINE: line length of 82 exceeds 80 columns
#357: FILE: src/adapter.c:5686:
+				adapter, device_get_address(device), bdaddr_type);

WARNING:LONG_LINE: line length of 81 exceeds 80 columns
#1011: FILE: src/device.c:4840:
+				effective = device_effective_allowed_bearers_str(

WARNING:LONG_LINE: line length of 83 exceeds 80 columns
#1014: FILE: src/device.c:4843:
+					store_allowed_bearers(key_file, effective);

WARNING:LONG_LINE: line length of 81 exceeds 80 columns
#1021: FILE: src/device.c:4850:
+			effective = device_effective_allowed_bearers_str(device);

/home/runner/work/bluez/bluez/src/patch/15032633.patch total: 0 errors, 4 warnings, 1408 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15032633.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bearer::test_bearer_allowed_bearers[hosts14-vm2]: AssertionError: assert 'org.freedesktop.DBus.Error.UnknownMethod' == 'org.bluez.Error.Failed'

      - org.bluez.Error.Failed
      + org.freedesktop.DBus.Error.UnknownMethod
FAIL functional.test_bearer::test_bearer_allowed_bearers_persistence[hosts15-vm2]: pytest_bluezenv.rpc.RemoteError: Device info not found for 00:aa:01:01:00:42
    Remote traceback:
        Traceback (most recent call last):
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/rpc.py", line 102, in server_stream
            result = method(*msg["a"], **msg["kw"])
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/env.py", line 256, in call_plugin
            return getattr(self.plugins[name], method)(*a, **kw)
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
          File "/home/runner/work/bluez/bluez/src/src/test/functional/test_bearer.py", line 286, in stored_allowed_bearers
            contents = self._device_info_file(address).read_text(encoding="utf-8")
                       ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
          File "/home/runner/work/bluez/bluez/src/src/test/functional/test_bearer.py", line 298, in _device_info_file
            raise FileNotFoundError(f"Device info not found for {address}")
        FileNotFoundError: Device info not found for 00:aa:01:01:00:42
FAIL functional.test_bearer::test_bearer_allowed_bearers_bredr_mode[hosts17-vm2]: AssertionError: assert 'org.freedesktop.DBus.Error.UnknownProperty' is None
     +  where 'org.freedesktop.DBus.Error.UnknownProperty' = <function PluginProxy.__getattr__.<locals>.<lambda> at 0x7eca7b3eb8a0>('00:aa:01:01:00:42', 'AllowedBearers', 'bredr')
     +    where <function PluginProxy.__getattr__.<locals>.<lambda> at 0x7eca7b3eb8a0> = <pytest_bluezenv.env.PluginProxy object at 0x7eca7ad5de50>.set_device_property
     +      where <pytest_bluezenv.env.PluginProxy object at 0x7eca7ad5de50> = <pytest_bluezenv.env.HostProxy object at 0x7eca7acf0b90>.bearers
     +    and   '00:aa:01:01:00:42' = <pytest_bluezenv.env.HostProxy object at 0x7eca7b32f490>.bdaddr


https://github.com/bluez/bluez/pull/2942

---
Regards,
Linux Bluetooth


--===============3417750450210862704==--
