Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288216;
	b=ChtZhXXNvY8TJ3cb3Mh2SDbzBRwYyy2CJbMmPCgsGfa3Ar377S2CA1ipcWVcffOaUGR4
	 w3ngflJBORw1Pxrma8lv1tmnIiDB22oMy3ZQks9QUaVUJ1s+QPHxV455K+PcZ/GsvP8WI
	 ZdAo/3ksSQXFcnX5xojCPIGgrBs7PRROWZrwOMH+wupYsSJeaJjAtqH2+HoxpgvoNba2u
	 NvcqzKxtb9UVeP3yIoHnFVu0UdYDcqBDSBAGJsLCaLdvhAssnVgt1e/td6H6n/u8kvzUx
	 2RFnnjZcmH6cpKSbaxgrYwVoiZLq/t3RlcfcBe18qyD7xkwiI/1EIbFYZZCYNGExVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8Ld80RtP5h2O2ZbNwMxE1PJvXRdM1FTz1BcjCAw8z3Y=;
	b=S3lzMk+mlqKXmhhZPN4q/RrkAwr7y9/LMahHiKeuVPYXo9VSpZ7Xo0iWzf1sgKgOTDEA
	 vltswKKj5iAU9bvsYzfcdeRIsnRqq1jwPeQBfgKBB3Eoh4fCmm0Tm9SuhBma3rTL9OYXb
	 zk+ZAAECNSXwlHI6iBtHSTvCk9FDqiMqKaqpOvBEUXWj39toQTY46aMFRl6Nja/KxEx2S
	 Ph43kOICGSmpRKY2/nMhEoSD96gZizYtsMzvoZE+o+CpP+y8QG1rvliqGGt/ri4q7Nt1/
	 OKUvOWMT7N4qi4POBPhhELSD+t7LV1MXyY1PVQp0qWxgX7vKtzNoJf27zF8tX7fK6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NY/WXa/v";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8844C606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 22:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8844C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY/WXa/v
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94bc68130cfso12611685a.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 14:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288214; x=1797893014; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Ld80RtP5h2O2ZbNwMxE1PJvXRdM1FTz1BcjCAw8z3Y=;
        b=NY/WXa/vrJiv/oKiR3tqXoUHcFU8tTn+mYYDVsJwtGGQ1aaZBbvV/AOBCNrcmOjboZ
         5Q9wix3MDhXY1QUPdSbVlFJUG+Vcge3UGzIYSxuNt6RIOSINO+8MSOx9LJ4tQj/bEoJF
         nQa5PpV2ebk4TEpdCb5iyi09u6LqiuHKNps3uf8HVt51DYwqNmX3jVIPIto2AbRIrDQh
         hZNrX0bKT3vEGo8qMxV9Wb0bLkuxxhxxZaE0hgYOJpgDVQCIgT2DaG0J7p/XTcOHpPP9
         1jUBqEiwB46FlImtTGIQrQTtt357bWHMQu4TpRk7cl8XPCbs8LfEe4n5M4PLnzaHtRBb
         yC+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288214; x=1797893014;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Ld80RtP5h2O2ZbNwMxE1PJvXRdM1FTz1BcjCAw8z3Y=;
        b=cedl15iQFY5/Ddc9JgjPhB4cLyz8f9Rw1ibIjbL21h2czjwiQ+gIvJS5xBB2M/b2Ne
         FeY2KlAkf2djq1lUiVxwO8SMONHzgngIGr6D/wy/t014s1a8RTxXDwMNApGuJsQZ2R1x
         g8CKuKfsm5df+fumvzVG5/siu9c2XHMTEH9TQUYWpZ2HhbE1j2qiCw1liphbxb5pwXTd
         VMZuvssGrCztWXPzDEQWtOyYBbk8NUmcEQY/pZDaeNWwx6uYK/aDZZar371vY1suH1kc
         r2Pxu5HbWLkDAdnF+5s2R6X66DDEIJvzWT93aTTN5hcpJ0B4owWQqngQURGqVcoeG7bv
         1aLg==
X-Gm-Message-State: APuU4Z995b/ZahTjf/bjw/I5p0n2TnnlU+9dOSRsmsFuHbrNs703lwVn
	238W8p0awm83ciV14ZfUJWCIYIXGgEO+JBEH7kbbmiBW+a7QVbIOr9oq5dB9TQ==
X-Gm-Gg: AZFdTZekyWdFo/6BkTmmsBGMGXkGb2DlT0Rem6lI/gMWFJhDJlClEl9Xheo9t/jYMGR
	7zO+iEjtW1oX4LYUQtuxiZp3ldxg4brCXw2PF8xQnZQaKVgHaAsqjBE8sd6P3xIaFlUpq1n/DuV
	WZVV1JiT/XWhFIe8vZOMl8hzE8oFXmHABC3TnVd/VA4PtFd+PSp5NzUbDCCbmfAuRHaygWJvudi
	X4w7O2TdetgC3HRGC7UCfAI6vR1GvkYXR46ebivo+OWMNUlw8z/uBG+TucdYZeDWUYjIpG0SHnH
	Il0cqzeo8/FXUvfnyWNFJd3LGcvL40X+GwsADJFcdEaNugn31hR6uoAyCkTllppPUediAsl6Q8j
	MZ1StJlp2EVrCEF6JInmOZmj0pm5oBAw4JDYuVyxIxaFm7spEM7kkg2bV2vzZnoN0W+mUi/c8mA
	25zkE+4EaOSH8AU7SfkDgpPkOojniGlbxkpm89oqPgtVJTANQbrW0BQTcLF41k5if5hRwOl3sjv
	Kz67YBcfC4sV+7w/V0bN2SoXCWZb9jR2fXBdXfqKAzwrkM+pTVva6r3XZIsvKAc5IqBeJkYovmr
	mTwwLQ==
X-Received: by 2002:a05:620a:3b07:b0:94c:773e:aab8 with SMTP id af79cd13be357-94c773eaee4mr822096385a.66.1797288214339;
        Mon, 14 Dec 2026 14:43:34 -0800 (PST)
Received: from [172.17.0.2] ([20.55.87.51])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad73065fsm30580485a.21.2026.12.14.14.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:43:33 -0800 (PST)
Message-ID: <6b207115.8f6c3373.2ad190.f7d1@mx.google.com>
Date: Mon, 14 Dec 2026 14:43:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5295360103641744311=="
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
Subject: RE: Bluetooth management and broadcast sink fixes and tests
In-Reply-To: <20261214192527.1170503-2-luiz.dentz@gmail.com>
References: <20261214192527.1170503-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5295360103641744311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243400/

---Test result---

Test Summary:
CheckPatch                    PASS      2.07 seconds
GitLint                       PASS      1.35 seconds
BuildEll                      PASS      21.38 seconds
BluezMake                     PASS      330.41 seconds
MakeCheck                     PASS      15.17 seconds
MakeDistcheck                 PASS      157.90 seconds
CheckValgrind                 PASS      380.37 seconds
CheckSmatch                   PASS      333.57 seconds
bluezmakeextell               PASS      105.88 seconds
TestFunctional                FAIL      1381.16 seconds
IncrementalBuild              FAIL      11.09 seconds
ScanBuild                     PASS      1256.33 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_a2dp::test_a2dp_open_collision[hosts1-vm2]: pytest_bluezenv.rpc.RemoteError: <pexpect.popen_spawn.PopenSpawn object at 0x7f829ae66a50>
    searcher: searcher_re:
        0: re.compile(b'Device 00:AA:01:01:00:42')
    <pexpect.popen_spawn.PopenSpawn object at 0x7f829ae66a50>
    searcher: searcher_re:
        0: re.compile(b'Device 00:AA:01:01:00:42')
    Remote traceback:
        Traceback (most recent call last):
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/rpc.py", line 102, in server_stream
            result = method(*msg["a"], **msg["kw"])
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/env.py", line 256, in call_plugin
            return getattr(self.plugins[name], method)(*a, **kw)
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/host_plugins.py", line 441, in expect
            ret = ctl.expect(*a, **kw)
          File "/usr/lib/python3/dist-packages/pexpect/spawnbase.py", line 354, in expect
            return self.expect_list(compiled_pattern_list,
                   ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
                    timeout, searchwindowsize, async_)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          File "/usr/lib/python3/dist-packages/pexpect/spawnbase.py", line 383, in expect_list
            return exp.expect_loop(timeout)
                   ~~~~~~~~~~~~~~~^^^^^^^^^
          File "/usr/lib/python3/dist-packages/pexpect/expect.py", line 181, in expect_loop
            return self.timeout(e)
                   ~~~~~~~~~~~~^^^
          File "/usr/lib/python3/dist-packages/pexpect/expect.py", line 144, in timeout
            raise exc
        pexpect.exceptions.TIMEOUT: <pexpect.popen_spawn.PopenSpawn object at 0x7f829ae66a50>
        searcher: searcher_re:
            0: re.compile(b'Device 00:AA:01:01:00:42')
        <pexpect.popen_spawn.PopenSpawn object at 0x7f829ae66a50>
        searcher: searcher_re:
            0: re.compile(b'Device 00:AA:01:01:00:42')
FAIL functional.test_a2dp::test_a2dp_open_collision[hosts1-vm2]: failed on teardown with "pytest_bluezenv.utils.SanitizerWarning: [btvirt] ==217745==ERROR: AddressSanitizer: heap-use-after-free on address 0x77ab51be0f50 at pc 0x5d6b0206c7ce bp 0x7fff31dfd020 sp 0x7fff31dfd010
    READ of size 4 at 0x77ab51be0f50 thread T0
        #0 0x5d6b0206c7cd in timeout_callback emulator/timeout.c:47
        #1 0x5d6b0207b875 in timeout_callback src/shared/mainloop.c:271
        #2 0x5d6b0207c9a6 in mainloop_run src/shared/mainloop.c:125
        #3 0x5d6b0207f2ca in mainloop_run_with_signal src/shared/mainloop-notify.c:196
        #4 0x5d6b01fba1a9 in main emulator/main.c:417
        #5 0x7b6b52c16600 in __libc_start_call_main ../sysdeps/nptl/libc_start_call_main.h:59
        #6 0x7b6b52c16717 in __libc_start_main_impl ../csu/libc-start.c:360
        #7 0x5d6b01fbb024 in _start (/home/runner/work/bluez/bluez/src/src/emulator/btvirt+0x155024) (BuildId: 3e85a20d31752213bfb7402f3b36f5a1f25c952b)

    0x77ab51be0f50 is located 0 bytes inside of 40-byte region [0x77ab51be0f50,0x77ab51be0f78)
    freed by thread T0 here:
        #0 0x7b6b535543ff in free ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:51
        #1 0x5d6b0207b5ca in timeout_destroy src/shared/mainloop.c:252

    previously allocated by thread T0 here:
        #0 0x7b6b5355560f in malloc ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:67
        #1 0x5d6b0206ef25 in util_malloc src/shared/util.c:46

    SUMMARY: AddressSanitizer: heap-use-after-free emulator/timeout.c:47 in timeout_callback
    Shadow bytes around the buggy address:
      0x77ab51be0c80: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
      0x77ab51be0d00: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x77ab51be0d80: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fd
      0x77ab51be0e00: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x77ab51be0e80: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fd
    =>0x77ab51be0f00: fa fa fd fd fd fd fd fd fa fa[fd]fd fd fd fd fa
      0x77ab51be0f80: fa fa fd fd fd fd fd fd fa fa fa fa fa fa fa fa
      0x77ab51be1000: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x77ab51be1080: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x77ab51be1100: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x77ab51be1180: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
    Shadow byte legend (one shadow byte represents 8 application bytes):
      Addressable:           00
      Partially addressable: 01 02 03 04 05 06 07 
      Heap left redzone:       fa
      Freed heap region:       fd
      Stack left redzone:      f1
      Stack mid redzone:       f2
      Stack right redzone:     f3
      Stack after return:      f5
      Stack use after scope:   f8
      Global redzone:          f9
      Global init order:       f6
      Poisoned by user:        f7
      Container overflow:      fc
      Array cookie:            ac
      Intra object redzone:    bb
      ASan internal:           fe
    ..."
##############################
Test: IncrementalBuild - FAIL
Desc: Incremental build with the patches in the series
Output:

error: patch failed: doc/org.bluez.MediaTransport.rst:332
error: doc/org.bluez.MediaTransport.rst: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"


https://github.com/bluez/bluez/pull/3047

---
Regards,
Linux Bluetooth


--===============5295360103641744311==--
