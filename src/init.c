#include <stdio.h>
#include <unistd.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <errno.h>

void print_banner(char msg[]){

	printf("\n==============================\n");
	printf("%s",msg);
	printf("\n==============================\n");
}
int main(void){
while(true){
		//fflush(stdout);
		printf("\n");
		mkdir("/proc",0755); //Processes, memory and CPU info
		mkdir("/sys",0755); //Hardware and kernel settings
		mkdir("/dev",0755); //Device files, such as disks
			
		printf("Mounting /proc\n");
		//Processes, memory and CPU info	
		int mount_res=mount("proc","/proc","proc",0,NULL);
		if(mount_res == -1){
			printf("ERROR: proc cannot be mounted");
			printf("Error Number:%d",errno);
			return -1;
			}
		
		printf("Mounting /sys\n");
		mount_res = mount("sys","/sys","sysfs",0,NULL);
		
		if(mount_res == -1){
			printf("ERROR: sys cannot be mounted");
			printf("Error Number:%d",errno);
			return -1;
			}
		
		printf("Mounting /dev\n");
		mount_res = mount("dev","/dev","devtmpfs",0,NULL);
		
		if(mount_res == -1){
			printf("ERROR: dev cannot be mounted");
			printf("Error Number:%d",errno);
			return -1;
			}
		

		printf("Mounted Successfully!\n");
		
		//Reading from /proc streams	
		print_banner("Mounts");
		char buff [256];
		FILE *stream_info = fopen("/proc/mounts","r");
		while( fgets(buff,sizeof(buff),stream_info) != NULL){
			printf("%s",buff);
		}
		printf("Mounts read successfully!\n");
		
		print_banner("Meminfo");	
		stream_info = fopen("/proc/meminfo","r");
		int idx =0 ;
		while( fgets(buff,sizeof(buff),stream_info) != NULL && idx < 3 ){
			printf("%s",buff);
			idx++;
		}
		printf("\n---Continue---\n");
		printf("Memory read successfully!\n");

		sleep(1);
	}
	return 0;
}
